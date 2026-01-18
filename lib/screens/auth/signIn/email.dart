import 'package:eventchain/utils/size_utils.dart';
import 'package:flutter/material.dart';
import '../../../utils/ui_helper.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeUtils.height(context, 0.25),
      width: SizeUtils.width(context, 0.7),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          emailText(context),
          SizedBox(height: SizeUtils.height(context, 0.005)),
          inputField(context),
          SizedBox(height: SizeUtils.height(context, 0.005)),
          passwordText(context),
          SizedBox(height: SizeUtils.height(context, 0.005)),
          passInputField(context),
          SizedBox(height: SizeUtils.height(context, 0.005)),
          signIn(context),
        ],
      ),
    );
  }
}

Widget emailText(BuildContext context) {
  return ColoredBox(
  color: const Color.fromARGB(255, 255, 255, 255),
    child: SizedBox(
      height: SizeUtils.text(context, 0.04125),
      child: Row(
        children: [
          UiHelper.customText(
            text: "Email",
            textColor: 0xFF0A0A0A,
            fontWeight: FontWeight.normal,
            fontSize: SizeUtils.text(context, 0.04),
          ),
        ],
      ),
    ),
  );
}

Widget passwordText(BuildContext context) {
  return ColoredBox(
    color: const Color.fromARGB(255, 255, 255, 255),
    child: SizedBox(
      height: SizeUtils.text(context, 0.04125),
      child: Row(
        children: [
          UiHelper.customText(
            text: "Password",
            textColor: 0xFF0A0A0A,
            fontWeight: FontWeight.normal,
            fontSize: SizeUtils.text(context, 0.04),
          ),
        ],
      ),
    ),
  );
}

Widget inputField(BuildContext context) {
  return SizedBox(
    height: SizeUtils.height(context, 0.055),
    child: TextField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xFFF3F4F6),
        hintText: "you@example.com",
        hintStyle: TextStyle(
          color: Color(0xFFB0B0BF),
          fontSize: SizeUtils.text(context, 0.035),
        ),
        prefixIcon: Icon(
          Icons.email_outlined,
          color: Color(0xFF9797AA),
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: SizeUtils.height(context, 0.024),
          horizontal: SizeUtils.width(context, 0.02),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
          borderSide: BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
          borderSide: BorderSide(color: Color(0xFF9810FA)),
        ),
      ),
    ),
  );
}

Widget passInputField(BuildContext context) {
  return SizedBox(
    height: SizeUtils.height(context, 0.055),
    child: TextField(
      obscureText: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xFFF3F4F6),
        hintText: "******",
        hintStyle: TextStyle(
          color: Color(0xFFB0B0BF),
          fontSize: SizeUtils.text(context, 0.035),
        ),
        prefixIcon: Icon(
          Icons.lock_outline,
          color: Color(0xFF9797AA),
        ),
        suffixIcon: TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size(SizeUtils.width(context, 0.15), 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            "Forgot?",
            style: TextStyle(
              color: Color(0xFF9810FA),
              fontWeight: FontWeight.w600,
              fontSize: SizeUtils.text(context, 0.033),
            ),
          ),
        ),
        suffixIconConstraints: BoxConstraints(
          minHeight: SizeUtils.height(context, 0.04),
          minWidth: SizeUtils.width(context, 0.15),
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: SizeUtils.height(context, 0.024),
          horizontal: SizeUtils.width(context, 0.02),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
          borderSide: BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
          borderSide: BorderSide(color: Color(0xFF9810FA)),
        ),
      ),
    ),
  );
}

Widget signIn(BuildContext context) {
  return SizedBox(
    height: SizeUtils.height(context, 0.055),
    width: SizeUtils.width(context, 0.7),
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF9810FA),
            Color(0xFF4D63EA),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SizeUtils.height(context, 0.012)),
          ),
        ),
        child: UiHelper.customText(
          text: "Sign In",
          textColor: 0xFFFFFFFF,
          fontWeight: FontWeight.w600,
          fontSize: SizeUtils.text(context, 0.038),
        ),
      ),
    ),
  );
}
