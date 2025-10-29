import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/color_constants.dart';
import '../../domain/entities/group.dart';
import '../providers/group_provider.dart';

class AddGroupPage extends StatefulWidget {
  const AddGroupPage({super.key});

  @override
  State<AddGroupPage> createState() => _AddGroupPageState();
}

class _AddGroupPageState extends State<AddGroupPage> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final List<MemberInput> _members = [];

  @override
  void initState() {
    super.initState();
    // Add yourself as first member
    _members.add(MemberInput(name: 'Bạn', isYou: true));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    for (var member in _members) {
      member.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Tạo nhóm mới'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGroupNameInput(),
            const SizedBox(height: 20),
            _buildTotalAmountInput(),
            const SizedBox(height: 24),
            _buildMembersList(),
            const SizedBox(height: 16),
            _buildAddMemberButton(),
            const SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupNameInput() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _nameController,
        decoration: const InputDecoration(
          labelText: 'Tên nhóm',
          hintText: 'Ví dụ: Ăn nhậu team',
          border: InputBorder.none,
          prefixIcon: Icon(Icons.group_outlined),
        ),
      ),
    );
  }

  Widget _buildTotalAmountInput() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tổng số tiền',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            decoration: const InputDecoration(
              hintText: '0',
              hintStyle: TextStyle(
                color: AppColors.textHint,
              ),
              suffixText: 'đ',
              suffixStyle: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembersList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Thành viên',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              '${_members.length} người',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._members.asMap().entries.map((entry) {
          final index = entry.key;
          final member = entry.value;

          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: member.isYou ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withValues(alpha: 0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: member.isYou
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : AppColors.background,
                  child: Icon(
                    member.isYou ? Icons.person : Icons.person_outline,
                    color: member.isYou
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: member.controller,
                    enabled: !member.isYou,
                    decoration: InputDecoration(
                      hintText: 'Tên thành viên',
                      border: InputBorder.none,
                      suffixIcon: member.isYou
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'Bạn',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            )
                          : null,
                    ),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          member.isYou ? FontWeight.bold : FontWeight.normal,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                if (!member.isYou)
                  IconButton(
                    icon: const Icon(Icons.close, color: AppColors.error),
                    onPressed: () {
                      setState(() {
                        _members[index].dispose();
                        _members.removeAt(index);
                      });
                    },
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildAddMemberButton() {
    return OutlinedButton.icon(
      onPressed: () {
        setState(() {
          _members.add(MemberInput());
        });
      },
      icon: const Icon(Icons.person_add),
      label: const Text('Thêm thành viên'),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        padding: const EdgeInsets.symmetric(vertical: 16),
        minimumSize: const Size(double.infinity, 0),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _saveGroup,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.secondaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            alignment: Alignment.center,
            child: const Text(
              'Tạo nhóm',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveGroup() async {
    // Validation
    if (_nameController.text.trim().isEmpty) {
      _showError('Vui lòng nhập tên nhóm');
      return;
    }

    if (_amountController.text.isEmpty) {
      _showError('Vui lòng nhập tổng số tiền');
      return;
    }

    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showError('Số tiền không hợp lệ');
      return;
    }

    // Validate members
    final memberNames = <String>[];
    for (var member in _members) {
      final name = member.controller.text.trim();
      if (name.isEmpty) {
        _showError('Vui lòng nhập tên cho tất cả thành viên');
        return;
      }
      if (memberNames.contains(name)) {
        _showError('Tên thành viên không được trùng');
        return;
      }
      memberNames.add(name);
    }

    if (_members.length < 2) {
      _showError('Nhóm phải có ít nhất 2 thành viên');
      return;
    }

    // Create group
    final group = Group(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      totalAmount: amount,
      members: _members
          .map((m) => Member(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: m.controller.text.trim(),
                isYou: m.isYou,
              ))
          .toList(),
      isSettled: false,
      createdAt: DateTime.now(),
    );

    // Save
    final provider = context.read<GroupProvider>();
    final success = await provider.addGroup(group);

    if (success && mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã tạo nhóm')),
      );
    } else if (mounted) {
      _showError('Có lỗi xảy ra, vui lòng thử lại');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }
}

class MemberInput {
  final TextEditingController controller;
  final bool isYou;

  MemberInput({String? name, this.isYou = false})
      : controller = TextEditingController(text: name);

  void dispose() {
    controller.dispose();
  }
}
