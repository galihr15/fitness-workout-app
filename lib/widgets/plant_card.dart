import 'package:flutter/material.dart';
import '../providers/plant_provider.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onWater;

  const PlantCard({
    super.key,
    required this.plant,
    required this.onWater,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.local_florist,
                    size: 40,
                    color: Colors.green[600],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plant.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        plant.type,
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildWaterIndicator(),
                      _buildHealthIndicator(),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onWater,
                icon: const Icon(Icons.water_drop),
                label: const Text('Water Plant'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[50],
                  foregroundColor: Colors.blue[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Water: ${plant.waterLevel}%',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'Next: ${_getNextWateringTime()}',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: plant.waterLevel / 100,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(
            plant.waterLevel < 30 ? Colors.red : Colors.blue,
          ),
          minHeight: 6,
        ),
      ],
    );
  }

  Widget _buildHealthIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          'Health: ${plant.health}%',
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: plant.health / 100,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(
            plant.health < 50 ? Colors.orange : Colors.green,
          ),
          minHeight: 6,
        ),
      ],
    );
  }

  String _getNextWateringTime() {
    final nextWatering = plant.lastWatered.add(Duration(hours: plant.waterInterval));
    final now = DateTime.now();
    final difference = nextWatering.difference(now);
    
    if (difference.inHours <= 0) {
      return 'Now';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }
}