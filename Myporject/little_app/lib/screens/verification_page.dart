import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_page.dart';

class VerificationPage extends StatefulWidget {

  final String email;

  const VerificationPage({
    super.key,
    required this.email,
  });

  @override
  State<VerificationPage> createState() =>
      _VerificationPageState();
}

class _VerificationPageState
    extends State<VerificationPage> {

  final codeController =
  TextEditingController();

  bool loading=false;

  Future<void> verifyAccount() async {

    final code=
    codeController.text.trim();

    if(code.isEmpty){
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Please enter OTP"),
        ),
      );
      return;
    }

    setState(() {
      loading=true;
    });

    final success=
    await ApiService.verifyAccount(
      email: widget.email,
      code: code,
    );

    setState(() {
      loading=false;
    });

    if(!mounted) return;

    if(success){

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              "Account verified successfully"),
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_)=>
          const LoginPage(),
        ),
            (route)=>false,
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Invalid OTP"),
        ),
      );
    }
  }

  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }

  InputDecoration otpStyle(){
    return InputDecoration(
      hintText:"Enter OTP",
      prefixIcon:
      const Icon(Icons.lock_clock),

      filled:true,
      fillColor:
      Colors.grey.shade100,

      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(18),
        borderSide:
        BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      resizeToAvoidBottomInset:true,

      body: Container(
        decoration:
        const BoxDecoration(
          gradient:LinearGradient(
            begin:Alignment.topCenter,
            end:Alignment.bottomCenter,
            colors:[
              Color(0xffeef4ff),
              Colors.white
            ],
          ),
        ),

        child: SafeArea(
          child: LayoutBuilder(
            builder:
                (context,constraints){

              return SingleChildScrollView(
                physics:
                const BouncingScrollPhysics(),

                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior
                    .onDrag,

                child: ConstrainedBox(
                  constraints:
                  BoxConstraints(
                    minHeight:
                    constraints.maxHeight,
                  ),

                  child: IntrinsicHeight(
                    child: Padding(
                      padding:
                      const EdgeInsets.all(
                          24),

                      child: Column(
                        mainAxisSize:
                        MainAxisSize.min,

                        children:[

                          const SizedBox(
                              height:40),

                          // icon
                          Container(
                            height:110,
                            width:110,

                            decoration:
                            BoxDecoration(
                              shape:
                              BoxShape.circle,

                              gradient:
                              const LinearGradient(
                                colors:[
                                  Colors.indigo,
                                  Colors.blueAccent
                                ],
                              ),

                              boxShadow:[
                                BoxShadow(
                                  blurRadius:20,
                                  color: Colors.indigo
                                      .withOpacity(.25),
                                  offset:
                                  const Offset(
                                      0,8),
                                )
                              ],
                            ),

                            child:
                            const Icon(
                              Icons
                                  .verified_user,
                              size:52,
                              color:
                              Colors.white,
                            ),
                          ),

                          const SizedBox(
                              height:30),

                          const Text(
                            "Verify Account",
                            style:TextStyle(
                              fontSize:34,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                              height:10),

                          Text(
                            "We've sent a code to",
                            style:TextStyle(
                              color:
                              Colors.grey,
                              fontSize:16,
                            ),
                          ),

                          const SizedBox(
                              height:6),

                          Text(
                            widget.email,
                            style:
                            const TextStyle(
                              fontWeight:
                              FontWeight.w600,
                              fontSize:16,
                            ),
                          ),

                          const SizedBox(
                              height:35),

                          Container(
                            padding:
                            const EdgeInsets
                                .all(26),

                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white,

                              borderRadius:
                              BorderRadius
                                  .circular(
                                  30),

                              boxShadow:const[
                                BoxShadow(
                                  blurRadius:
                                  20,
                                  color:
                                  Colors.black12,
                                  offset:
                                  Offset(
                                      0,8),
                                )
                              ],
                            ),

                            child: Column(
                              children:[

                                const Text(
                                  "Enter OTP Below",
                                  style:
                                  TextStyle(
                                    fontSize:
                                    18,
                                    fontWeight:
                                    FontWeight
                                        .w600,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                    24),

                                TextField(
                                  controller:
                                  codeController,

                                  keyboardType:
                                  TextInputType
                                      .number,

                                  textAlign:
                                  TextAlign
                                      .center,

                                  style:
                                  const TextStyle(
                                    letterSpacing:
                                    8,
                                    fontSize:
                                    24,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),

                                  decoration:
                                  otpStyle(),
                                ),

                                const SizedBox(
                                    height:
                                    26),

                                SizedBox(
                                  width:double
                                      .infinity,
                                  height:56,

                                  child:
                                  DecoratedBox(
                                    decoration:
                                    BoxDecoration(
                                      gradient:
                                      const LinearGradient(
                                        colors:[
                                          Color(
                                              0xff4f6cff),
                                          Color(
                                              0xff6d4dff),
                                        ],
                                      ),

                                      borderRadius:
                                      BorderRadius.circular(
                                          18),
                                    ),

                                    child:
                                    ElevatedButton(
                                      onPressed:
                                      loading
                                          ? null
                                          : verifyAccount,

                                      style:
                                      ElevatedButton.styleFrom(
                                        backgroundColor:
                                        Colors.transparent,
                                        shadowColor:
                                        Colors.transparent,
                                      ),

                                      child:
                                      loading
                                          ? const CircularProgressIndicator(
                                        color:
                                        Colors.white,
                                      )
                                          : const Text(
                                        "Verify OTP",
                                        style:
                                        TextStyle(
                                          color:
                                          Colors.white,
                                          fontSize:
                                          17,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                    24),

                                TextButton(
                                  onPressed: (){
                                    // resend otp api later
                                  },
                                  child:
                                  const Text(
                                    "Resend Code",
                                    style:
                                    TextStyle(
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                )

                              ],
                            ),
                          ),

                          const SizedBox(
                              height:25),

                          TextButton(
                            onPressed:(){
                              Navigator.pop(
                                  context);
                            },
                            child:
                            const Text(
                              "Back to Signup",
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}