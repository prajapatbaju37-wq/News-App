import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/cubits/news_cubit.dart';
import 'package:newsapp/cubits/news_states.dart';
import 'package:newsapp/detailsscreen.dart';

class Newsapp extends StatelessWidget {
  const Newsapp({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController=TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('News App'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search',
              suffixIcon: IconButton(onPressed: (){
                context.read<NewsCubit>().news(query: searchController.text.toString());
              }, icon: Icon(Icons.search)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8)
              )
            ),
          ),
          Expanded(
            child: BlocBuilder<NewsCubit,NewsStates>(builder:(context,state){
              if(state is NewsLoadingStates){
                return Center(child: CircularProgressIndicator(),);
              }
              else if(state is NewsErrorStates){
                return Center(child: Text(state.error),);
              }
              else if(state is NewsLoadedStates){
                return ListView.builder(itemBuilder: (context,index){
                  final data=state.newsModel.articles![index];
                  return ListTile(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Detailsscreen(imgurl: data.urlToImage.toString(), desc: data.description.toString())));
                    },
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(data.urlToImage.toString()),
                    ),
                    title: Text(data.title.toString()),
                    subtitle: Text(data.description.toString()),
                  );
                },itemCount: state.newsModel.articles!.length,);
              }
              return Center(child: Text("No Data Found"),);
            }),
          ),
        ],
      ),
    );
  }
}
