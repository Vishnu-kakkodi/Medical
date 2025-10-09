// chat_screen.dart - Complete Fixed Version

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/chat_model.dart';
import 'package:medical_delivery_app/providers/chat_provider.dart';
import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  final String userId;
  final String riderId;
  final String chatPartnerName;
  final String currentUserType; 
  
  const ChatScreen({
    super.key,
    required this.userId,
    required this.riderId,
    required this.chatPartnerName,
    required this.currentUserType,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late ChatProvider _chatProvider;
  late AcceptPickupProvider _orderProvider;
  bool _showOrderPanel = false;
  Timer? _connectionCheckTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _chatProvider = Provider.of<ChatProvider>(context, listen: false);
    _orderProvider = Provider.of<AcceptPickupProvider>(context, listen: false);
    _initializeChat();
    _loadOrderData();
    _startConnectionCheck();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connectionCheckTimer?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Handle app lifecycle changes
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.resumed:
        print('App resumed - checking connection');
        _chatProvider.checkConnectionStatus();
        break;
      case AppLifecycleState.paused:
        print('App paused');
        break;
      default:
        break;
    }
  }

  // Start periodic connection check
  void _startConnectionCheck() {
    _connectionCheckTimer = Timer.periodic(Duration(seconds: 15), (timer) {
      if (mounted) {
        _chatProvider.checkConnectionStatus();
      }
    });
  }

  void _initializeChat() async {
    await _chatProvider.initializeChat(
      userId: widget.userId,
      riderId: widget.riderId,
    );
    
    // Scroll to bottom after loading messages
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom(animate: false);
    });
  }

  void _loadOrderData() async {
    // Load order data when chat screen opens
    await _orderProvider.fetchAllOrders();
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final message = _messageController.text.trim();
    _messageController.clear();

    // Scroll to bottom immediately for better UX
    _scrollToBottom();

    final success = await _chatProvider.sendMessage(
      userId: widget.userId,
      riderId: widget.riderId,
      message: message,
      senderType: widget.currentUserType,
    );

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_chatProvider.error.isNotEmpty ? _chatProvider.error : 'Failed to send message'),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: () {
              _messageController.text = message;
              _sendMessage();
            },
          ),
        ),
      );
    }
  }

  void _sendOrderMessage(AcceptedOrder order) async {
    final orderMessage = "Order #${order.order.id}\n"
        "Status: ${order.order.status}\n"
        "Total: \$${order.order.totalAmount.toStringAsFixed(2)}\n"
        "Payment: ${order.order.paymentMethod}";

    final success = await _chatProvider.sendMessage(
      userId: widget.userId,
      riderId: widget.riderId,
      message: orderMessage,
      senderType: widget.currentUserType,
    );

    if (success) {
      _scrollToBottom();
      setState(() {
        _showOrderPanel = false;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to send order details'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _scrollToBottom({bool animate = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients && _scrollController.position.maxScrollExtent > 0) {
        if (animate) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        } else {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
      }
    });
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';
    final displayHour = dateTime.hour > 12 ? dateTime.hour - 12 : (dateTime.hour == 0 ? 12 : dateTime.hour);
    return '${displayHour.toString().padLeft(2, '0')}:$minute $amPm';
  }

  bool _isCurrentUser(ChatMessage message) {
    return message.senderType == widget.currentUserType;
  }

  // Connection status indicator
  Widget _buildConnectionStatus() {
    return Consumer<ChatProvider>(
      builder: (context, chatProvider, child) {
        if (!chatProvider.isConnected) {
          return Container(
            width: double.infinity,
            color: Colors.orange[100],
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.wifi_off, color: Colors.orange, size: 16),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Reconnecting... Messages will be sent when connection is restored.',
                    style: TextStyle(color: Colors.orange, fontSize: 12),
                  ),
                ),
                TextButton(
                  onPressed: () => chatProvider.reconnectIfNeeded(),
                  child: const Text('Retry', style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<ChatProvider, AcceptPickupProvider>(
        builder: (context, chatProvider, orderProvider, child) {
          return Column(
            children: [
              // Header with map background
              Container(
                height: 140,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/mapimage.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Connection status in header
                        Container(
                          decoration: BoxDecoration(
                            color: chatProvider.isConnected ? Colors.green : Colors.red,
                            shape: BoxShape.circle,
                          ),
                          width: 12,
                          height: 12,
                        ),
                        const SizedBox(width: 8),
                        // Order info button
                        if (orderProvider.hasOrders)
                          Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  _showOrderPanel = !_showOrderPanel;
                                });
                              },
                              icon: Stack(
                                children: [
                                  const Icon(
                                    Icons.receipt_long,
                                    color: Color(0xFF6C5CE7),
                                    size: 20,
                                  ),
                                  if (orderProvider.totalOrderCount > 0)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 16,
                                          minHeight: 16,
                                        ),
                                        child: Text(
                                          '${orderProvider.totalOrderCount}',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Chat partner info
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    // User name and status
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.chatPartnerName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Row(
                          children: [
                            // Text(
                            //   chatProvider.isConnected ? 'Online' : 'Connecting...',
                            //   style: TextStyle(
                            //     fontSize: 14,
                            //     color: chatProvider.isConnected ? Colors.green : Colors.orange,
                            //   ),
                            // ),
                            if (orderProvider.hasOrders) ...[
                              const Text(' • ', style: TextStyle(color: Colors.grey)),
                              Text(
                                '${orderProvider.totalOrderCount} orders',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Connection status indicator
              _buildConnectionStatus(),
              
              // Order Panel (expandable)
              if (_showOrderPanel)
                Container(
                  height: 200,
                  color: Colors.grey[50],
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        color: Colors.white,
                        child: Row(
                          children: [
                            const Text(
                              'Orders',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => orderProvider.refreshData(),
                              icon: orderProvider.isLoading
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : const Icon(Icons.refresh, size: 20),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: orderProvider.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : orderProvider.allOrders.isEmpty
                                ? const Center(
                                    child: Text(
                                      'No orders available',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: orderProvider.allOrders.length,
                                    itemBuilder: (context, index) {
                                      final order = orderProvider.allOrders[index];
                                      return _buildOrderTile(order);
                                    },
                                  ),
                      ),
                    ],
                  ),
                ),
              
              // Divider
              Container(
                height: 1,
                color: Colors.grey[200],
              ),
              
              // Chat messages area
              Expanded(
                child: Container(
                  color: Colors.grey[50],
                  child: chatProvider.isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6C5CE7)),
                          ),
                        )
                      : chatProvider.messages.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.chat_bubble_outline,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'No messages yet',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const Text(
                                    'Start a conversation!',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  if (orderProvider.hasOrders) ...[
                                    const SizedBox(height: 16),
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        setState(() {
                                          _showOrderPanel = true;
                                        });
                                      },
                                      icon: const Icon(Icons.receipt_long),
                                      label: const Text('Share Order Details'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF6C5CE7),
                                        foregroundColor: Colors.white,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            )
                          : RefreshIndicator(
                              onRefresh: () => chatProvider.refreshChat(
                                userId: widget.userId,
                                riderId: widget.riderId,
                              ),
                              child: ListView.builder(
                                controller: _scrollController,
                                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                itemCount: chatProvider.messages.length,
                                itemBuilder: (context, index) {
                                  final message = chatProvider.messages[index];
                                  final isCurrentUser = _isCurrentUser(message);
                                  
                                  // Auto-scroll to bottom when new message arrives
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    if (index == chatProvider.messages.length - 1) {
                                      _scrollToBottom();
                                    }
                                  });
                                  
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 16.0),
                                    child: _buildMessageBubble(message, isCurrentUser),
                                  );
                                },
                              ),
                            ),
                ),
              ),
              
              // Error display
              // if (chatProvider.error.isNotEmpty || orderProvider.errorMessage.isNotEmpty)
              //   Container(
              //     width: double.infinity,
              //     color: Colors.red[100],
              //     padding: const EdgeInsets.all(8.0),
              //     child: Row(
              //       children: [
              //         const Icon(Icons.error, color: Colors.red, size: 16),
              //         const SizedBox(width: 8),
              //         Expanded(
              //           child: Text(
              //             chatProvider.error.isNotEmpty 
              //                 ? chatProvider.error 
              //                 : orderProvider.errorMessage,
              //             style: const TextStyle(color: Colors.red, fontSize: 12),
              //           ),
              //         ),
              //         IconButton(
              //           onPressed: () {
              //             chatProvider.clearError();
              //             orderProvider.clearError();
              //           },
              //           icon: const Icon(Icons.close, color: Colors.red, size: 16),
              //         ),
              //       ],
              //     ),
              //   ),
              
              // Message input area
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16.0),
                child: SafeArea(
                  child: Row(
                    children: [
                      // Order button
                      if (orderProvider.hasOrders)
                        Container(
                          width: 40,
                          height: 40,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                _showOrderPanel = !_showOrderPanel;
                              });
                            },
                            icon: const Icon(
                              Icons.receipt_long,
                              color: Color(0xFF6C5CE7),
                              size: 20,
                            ),
                          ),
                        ),
                      // Text input 
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: TextField(
                            controller: _messageController,
                            maxLines: null,
                            textInputAction: TextInputAction.send,
                            decoration: const InputDecoration(
                              hintText: 'Write your message',
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Send button
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: chatProvider.isSending ? Colors.grey : const Color(0xFF6C5CE7),
                          shape: BoxShape.circle,
                        ),
                        child: chatProvider.isSending
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : IconButton(
                                onPressed: chatProvider.isSending ? null : _sendMessage,
                                icon: const Icon(
                                  Icons.send,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrderTile(AcceptedOrder order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _getStatusColor(order.order.status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getStatusIcon(order.order.status),
            color: _getStatusColor(order.order.status),
            size: 20,
          ),
        ),
        title: Text(
          'Order #${order.order.id.substring(0, 8)}...',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Status: ${order.order.status}',
              style: TextStyle(
                color: _getStatusColor(order.order.status),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '\$${order.order.totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        trailing: IconButton(
          onPressed: () => _sendOrderMessage(order),
          icon: const Icon(
            Icons.send,
            size: 18,
            color: Color(0xFF6C5CE7),
          ),
        ),
        onTap: () => _sendOrderMessage(order),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.blue;
      case 'picked_up':
        return Colors.orange;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Icons.check_circle_outline;
      case 'picked_up':
        return Icons.local_shipping;
      case 'delivered':
        return Icons.check_circle;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.receipt;
    }
  }

  Widget _buildMessageBubble(ChatMessage message, bool isCurrentUser) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: isCurrentUser
          ? [
              const Expanded(child: SizedBox()),
              Flexible(
                child: _buildMessageContent(message, isCurrentUser),
              ),
            ]
          : [
              // _buildAvatar(isCurrentUser),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMessageContent(message, isCurrentUser),
              ),
            ],
    );
  }

  Widget _buildAvatar(bool isCurrentUser) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isCurrentUser ? const Color(0xFF6C5CE7) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.person,
        color: isCurrentUser ? Colors.white : Colors.grey[600],
        size: 20,
      ),
    );
  }

  Widget _buildMessageContent(ChatMessage message, bool isCurrentUser) {
    final isOrderMessage = message.message.startsWith('Order #');
    
    return Column(
      crossAxisAlignment: isCurrentUser 
          ? CrossAxisAlignment.end 
          : CrossAxisAlignment.start,
      children: [
        if (!isCurrentUser)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message.sender ?? widget.chatPartnerName,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'You',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              // _buildAvatar(isCurrentUser),
            ],
          ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: isCurrentUser 
                ? const Color(0xFF6C5CE7) 
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isOrderMessage ? Border.all(
              color: isCurrentUser ? Colors.white.withOpacity(0.3) : const Color(0xFF6C5CE7).withOpacity(0.3),
              width: 1,
            ) : null,
            boxShadow: isCurrentUser 
                ? null 
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isOrderMessage)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long,
                      size: 16,
                      color: isCurrentUser ? Colors.white : const Color(0xFF6C5CE7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Order Details',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isCurrentUser ? Colors.white : const Color(0xFF6C5CE7),
                      ),
                    ),
                  ],
                ),
              if (isOrderMessage) const SizedBox(height: 8),
              Text(
                message.message,
                style: TextStyle(
                  fontSize: 16,
                  color: isCurrentUser ? Colors.white : Colors.black,
                  fontFamily: isOrderMessage ? 'monospace' : null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _formatTime(message.timestamp),
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}