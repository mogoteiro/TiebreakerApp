import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {

    const ResultsScreen({super.key});

    @override
    Widget build(BuildContext context) {
        final ds = Provider.of<DecisionService>(context).currentResult;

        return DefaultTabController(
            length: 3,
            child: Scaffold(
                appBar: AppBar(
                    title:const Text('Analysis Results'),
                    bottom: const TabBar(
                        tabs: [
                            Tab(text: 'Pros & Cons'),
                            Tab(text: 'Comparison Table'),
                            Tab(text: 'SWOT Analysis'),
                        ],
                    ),
                ),
                body: TabBarView(
                    children: [
                        Markdown(data: ds!.prosAndCons ),
                        Markdown(data: ds.comparisonTable),
                        Markdown(data: ds.swotAnalysis),
                    ],
                ),
            ),
        );
    }
}