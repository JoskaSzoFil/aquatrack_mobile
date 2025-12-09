import 'package:aquatrack_mobile/models/garrafon_stats.dart';
import 'package:aquatrack_mobile/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:aquatrack_mobile/views/home.dart';
import 'package:aquatrack_mobile/views/history.dart';
import 'package:aquatrack_mobile/main.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  bool _isLoading = false;
  List<GarrafonStats> _garrafonStats = [];

  @override
  void initState() {
    super.initState();
    _loadGarrafonStats();
  }

  Future<void> _loadGarrafonStats() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final stats = await ApiService.getGarrafonesStats();
      setState(() {
        _garrafonStats = stats;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al cargar estadísticas: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas de Garrafones'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _garrafonStats.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('No hay estadísticas disponibles.'),
                      ElevatedButton(
                        onPressed: _loadGarrafonStats,
                        child: const Text('Actualizar Estadísticas'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _garrafonStats.length,
                  itemBuilder: (context, index) {
                    final stats = _garrafonStats[index];
                    final dataMap = <String, double>{
                      "Llenos": stats.garrafonesLlenos.toDouble(),
                      "Vacíos": stats.garrafonesVacios.toDouble(),
                    };
                    final colorList = <Color>[
                      const Color(0xFF0062A1),
                      const Color(0xFF003658),
                    ];

                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stats.nombre,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            PieChart(
                              dataMap: dataMap,
                              animationDuration: const Duration(milliseconds: 800),
                              chartLegendSpacing: 32,
                              chartRadius: MediaQuery.of(context).size.width / 3.2,
                              colorList: colorList,
                              initialAngleInDegree: 0,
                              chartType: ChartType.ring,
                              ringStrokeWidth: 32,
                              centerText:
                                  "${stats.garrafonesLlenos + stats.garrafonesVacios}\nTotal",
                              legendOptions: const LegendOptions(
                                showLegendsInRow: false,
                                legendPosition: LegendPosition.right,
                                showLegends: true,
                                legendTextStyle: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              chartValuesOptions: const ChartValuesOptions(
                                showChartValueBackground: true,
                                showChartValues: true,
                                showChartValuesInPercentage: false,
                                showChartValuesOutside: true,
                                decimalPlaces: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HistoryPage()),
            );
          } else if (index == 2) {
            // Ya estamos en Stats, no hacemos nada
          } else if (index == 3) {
            // Cerrar sesión y volver a la página principal
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const MainPage()),
              (route) => false,
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Historial',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Estadísticas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.logout),
            label: 'Cerrar Sesión',
          ),
        ],
      ),
    );
  }
}