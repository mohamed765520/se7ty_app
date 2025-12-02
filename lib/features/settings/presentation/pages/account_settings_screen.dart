import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ety/features/settings/presentation/cubit/settings_cubit.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إعدادات الحساب'),
          backgroundColor: const Color(0xFF0097A7),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              return ListView(
                children: [
                  const SizedBox(height: 6),
                  _labelValueRow(
                    context,
                    label: 'الاسم',
                    value: state.name,
                    fieldKey: 'name',
                  ),
                  const SizedBox(height: 10),
                  _labelValueRow(
                    context,
                    label: 'رقم الهاتف',
                    value: state.phone,
                    fieldKey: 'phone',
                  ),
                  const SizedBox(height: 10),
                  _labelValueRow(
                    context,
                    label: 'المدينة',
                    value: state.city,
                    fieldKey: 'city',
                  ),
                  const SizedBox(height: 10),
                  _labelValueRow(
                    context,
                    label: 'نبذة تعريفية',
                    value: state.bio,
                    fieldKey: 'bio',
                  ),
                  const SizedBox(height: 10),
                  _labelValueRow(
                    context,
                    label: 'العمر',
                    value: state.age,
                    fieldKey: 'age',
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _labelValueRow(
    BuildContext context, {
    required String label,
    required String value,
    required String fieldKey,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 16))),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => _showEditDialog(context, label, value, fieldKey),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F6F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 140, maxWidth: 220),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: Text(
                      value,
                      textAlign: TextAlign.left,
                      style: const TextStyle(fontSize: 15),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.edit, size: 18, color: Colors.black45),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showEditDialog(
    BuildContext context,
    String label,
    String initialValue,
    String fieldKey,
  ) async {
    final controller = TextEditingController(text: initialValue);
    final isPhone = fieldKey == 'phone';
    final isAge = fieldKey == 'age';

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('تعديل $label'),
          content: TextField(
            controller: controller,
            keyboardType: isPhone || isAge
                ? TextInputType.phone
                : TextInputType.text,
            maxLines: isPhone || isAge ? 1 : null,
            decoration: InputDecoration(hintText: 'أدخل $label'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isEmpty) return;
                final cubit = context.read<SettingsCubit>();
                switch (fieldKey) {
                  case 'name':
                    cubit.updateName(text);
                    break;
                  case 'phone':
                    cubit.updatePhone(text);
                    break;
                  case 'city':
                    cubit.updateCity(text);
                    break;
                  case 'bio':
                    cubit.updateBio(text);
                    break;
                  case 'age':
                    cubit.updateAge(text);
                    break;
                }
                Navigator.of(context).pop();
              },
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );
  }
}
