import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/cubits/history/history_cubit.dart';
import 'package:astacala_rescue_mobile/services/history_service.dart';
import 'package:astacala_rescue_mobile/models/disaster_report.dart';
import 'package:astacala_rescue_mobile/utils/app_colors.dart';
import 'package:astacala_rescue_mobile/utils/app_spacing.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryCubit(HistoryService())..loadUserReports(),
      child: const HistoryView(),
    );
  }
}

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Laporan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is HistoryError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Gagal memuat riwayat',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    state.message,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<HistoryCubit>().loadUserReports(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          if (state is HistoryLoaded) {
            if (state.reports.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Belum ada laporan',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Laporan yang Anda buat akan muncul di sini',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                // Statistics Header
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(AppSpacing.md),
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border:
                        Border.all(color: AppColors.primary.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Total Laporan Anda',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatCard(
                            context,
                            'Total',
                            state.statistics.totalReports,
                            AppColors.primary,
                          ),
                          _buildStatCard(
                            context,
                            'Menunggu',
                            state.statistics.pendingReports,
                            Colors.orange,
                          ),
                          _buildStatCard(
                            context,
                            'Selesai',
                            state.statistics.resolvedReports,
                            Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Filter Buttons (Future enhancement)
                // TODO: Add filter buttons for status, type, date range

                // Reports List
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<HistoryCubit>().loadUserReports();
                    },
                    child: ListView.builder(
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      itemCount: state.reports.length,
                      itemBuilder: (context, index) {
                        final report = state.reports[index];
                        return _buildReportCard(context, report);
                      },
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildStatCard(
      BuildContext context, String label, int value, Color color) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
              ),
        ),
      ],
    );
  }

  Widget _buildReportCard(BuildContext context, DisasterReport report) {
    final formattedDate = DateFormat('dd MMM yyyy, HH:mm', 'id_ID')
        .format(report.incidentTimestamp);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: () {
          _showReportDetails(context, report);
        },
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with type and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: _getDisasterTypeColor(report.disasterType)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Text(
                      _getDisasterTypeText(report.disasterType),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _getDisasterTypeColor(report.disasterType),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(report.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Text(
                      _getStatusText(report.status),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _getStatusColor(report.status),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.sm),

              // Title
              Text(
                report.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppSpacing.xs),

              // Location and date
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      report.locationName ?? 'Lokasi tidak diketahui',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.xs),

              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    formattedDate,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),

              // Severity indicator
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Text(
                    'Tingkat: ',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _getSeverityColor(report.severityLevel)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Text(
                      _getSeverityText(report.severityLevel),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _getSeverityColor(report.severityLevel),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReportDetails(BuildContext context, DisasterReport report) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          report.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailItem(
                  'Jenis Bencana', _getDisasterTypeText(report.disasterType)),
              _buildDetailItem('Status', _getStatusText(report.status)),
              _buildDetailItem(
                  'Tingkat Keparahan', _getSeverityText(report.severityLevel)),
              _buildDetailItem(
                  'Lokasi', report.locationName ?? 'Tidak diketahui'),
              _buildDetailItem(
                  'Waktu Kejadian',
                  DateFormat('dd MMMM yyyy, HH:mm', 'id_ID')
                      .format(report.incidentTimestamp)),
              if (report.description.isNotEmpty)
                _buildDetailItem('Deskripsi', report.description),
              if (report.estimatedAffected > 0)
                _buildDetailItem(
                    'Perkiraan Terdampak', '${report.estimatedAffected} orang'),
              if (report.images.isNotEmpty)
                _buildDetailItem(
                    'Foto', '${report.images.length} foto terlampir'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Color _getDisasterTypeColor(String type) {
    switch (type.toUpperCase()) {
      case 'EARTHQUAKE':
        return Colors.brown;
      case 'FLOOD':
        return Colors.blue;
      case 'FIRE':
        return Colors.red;
      case 'LANDSLIDE':
        return Colors.orange;
      case 'TSUNAMI':
        return Colors.indigo;
      case 'VOLCANIC':
        return Colors.deepOrange;
      default:
        return Colors.grey;
    }
  }

  String _getDisasterTypeText(String type) {
    switch (type.toUpperCase()) {
      case 'EARTHQUAKE':
        return 'Gempa Bumi';
      case 'FLOOD':
        return 'Banjir';
      case 'FIRE':
        return 'Kebakaran';
      case 'LANDSLIDE':
        return 'Longsor';
      case 'TSUNAMI':
        return 'Tsunami';
      case 'VOLCANIC':
        return 'Gunung Berapi';
      default:
        return type;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Colors.orange;
      case 'IN_PROGRESS':
        return Colors.blue;
      case 'RESOLVED':
        return Colors.green;
      case 'REJECTED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return 'Menunggu';
      case 'IN_PROGRESS':
        return 'Diproses';
      case 'RESOLVED':
        return 'Selesai';
      case 'REJECTED':
        return 'Ditolak';
      default:
        return status;
    }
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toUpperCase()) {
      case 'LOW':
        return Colors.green;
      case 'MEDIUM':
        return Colors.orange;
      case 'HIGH':
        return Colors.red;
      case 'CRITICAL':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _getSeverityText(String severity) {
    switch (severity.toUpperCase()) {
      case 'LOW':
        return 'Rendah';
      case 'MEDIUM':
        return 'Sedang';
      case 'HIGH':
        return 'Tinggi';
      case 'CRITICAL':
        return 'Kritis';
      default:
        return severity;
    }
  }
}
