import 'package:flutter/material.dart';

class module8class2 extends StatelessWidget {
   module8class2({super.key});

   final _formkey = GlobalKey<FormState>();
  TextEditingController phonecontroller =  TextEditingController();
  TextEditingController passwordcontroller =  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('module8class2'),
      ),
       body: Column(
      // crossAxisAlignment: CrossAxisAlignment.center,
      //   mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.network("https://cdn.pixabay.com/photo/2021/11/11/12/41/facebook-6786210_1280.png",
              height: 100,
              width: 100,

            ),
          ),
          Text('Login with phone',style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w300,
          ),),
          SizedBox(
            height: 50,
            width: 50,
          ),
          Form(child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                // Text('Phone number',style: TextStyle(
                //   fontWeight: FontWeight.w100,
                //   fontSize: 20,
                // ),
                // ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: phonecontroller,
                  decoration: InputDecoration(
                    hintText: 'Phone number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty)
                     { return('please enter your  number');
                     }
                    else if(value.length<11)
                      {return 'please enter valid number';
                      }
                    else {
                      return null;
                    }
                  },
                ),
                // Text('Password',style: TextStyle(
                //   fontWeight: FontWeight.w100,
                //   fontSize: 20,
                // ),
                // ),

                SizedBox(height: 10,),
                TextFormField(
                  controller: passwordcontroller,
                  obscureText: true,
                  decoration: InputDecoration(
                      hintText: 'Password',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )

                  ),
                  validator: (value){
                    if (value == null){
                      return 'please enter your password';
                    }
                  },
                ),
                SizedBox(height: 10,),

                ElevatedButton(onPressed: (){
                  if(_formkey.currentState!.validate()){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar
                      (content: Text('Login success')
                    )
                    );
                  }
                }, child: Text('submit',),)

              ],
            ),
          ))
        ],
      )
    );
  }
}
