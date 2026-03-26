import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'login_screen.dart'; // Needed for logout logic in header

class Convocatoria {
  final String title;
  final String subtitle;
  final String description;
  final int totalSpots;
  final int enrolled;
  final Color color;
  final IconData icon;

  Convocatoria({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.totalSpots,
    required this.enrolled,
    required this.color,
    required this.icon,
  });
}

class ConvocatoriasScreen extends StatefulWidget {
  const ConvocatoriasScreen({super.key});

  @override
  State<ConvocatoriasScreen> createState() => _ConvocatoriasScreenState();
}

class _ConvocatoriasScreenState extends State<ConvocatoriasScreen> {
  final List<Convocatoria> _convocatorias = [
    Convocatoria(
      title: 'Limpieza de Playas - Las Conchas',
      subtitle: 'Programa Intensivo • Próximo Sábado 8:00 AM',
      description: 'Únete a la mega campaña de recolección de macro-plásticos y redes fantasma en la zona costera de Las Conchas. Proveeremos guantes, costales y estaciones de hidratación.',
      totalSpots: 300,
      enrolled: 245,
      color: const Color(0xFF16A34A),
      icon: Icons.sailing,
    ),
    Convocatoria(
      title: 'Limpieza de Playas - Playa Bonita',
      subtitle: 'Jornada Continua • Todo el mes',
      description: 'Esfuerzo constante para mantener Playa Bonita libre de microplásticos y colillas. Ideal para empresas que deseen participar en formato "Team Building".',
      totalSpots: 500,
      enrolled: 412,
      color: const Color(0xFF3B82F6),
      icon: Icons.waves,
    ),
    Convocatoria(
      title: 'Limpieza de Playas - La Choya',
      subtitle: 'Rescate de Manglares y Estuarios • 2 Semanas',
      description: 'Enfoque vital en la zona del estuario de La Choya donde el flujo de marea acumula desechos pesados. Se requiere esfuerzo físico moderado.',
      totalSpots: 150,
      enrolled: 42,
      color: const Color(0xFFF59E0B),
      icon: Icons.beach_access,
    ),
  ];

  void _addConvocatoria(Convocatoria c) {
    setState(() {
      _convocatorias.add(c);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopNavBar(context),
              const SizedBox(height: 32),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildKPICards(),
              const SizedBox(height: 24),
              _buildConvocatoriasList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopNavBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.black54),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar convocatorias o cursos...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 24),
        IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54), onPressed: () {}),
        IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.black54), onPressed: () {}),
        IconButton(icon: const Icon(Icons.help_outline, color: Colors.black54), onPressed: () {}),
        const SizedBox(width: 16),
        if (MediaQuery.of(context).size.width > 600)
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('Portal de Usuario', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('Eco Ledger OS', style: TextStyle(fontSize: 10, color: Colors.black54)),
                ],
              ),
              const SizedBox(width: 12),
            ],
          ),
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFF0C2B20),
          child: Icon(Icons.person, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.redAccent),
          tooltip: 'Cerrar Sesión',
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gestión de Convocatorias',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
              ),
              SizedBox(height: 8),
              Text(
                'Organiza campañas de limpieza de playas y gestiona voluntarios.',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => _mostrarDialogoAgregar(context),
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Agregar', style: TextStyle(fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0C2B20),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildKPICards() {
    int totalVoluntarios = _convocatorias.fold(0, (sum, item) => sum + item.enrolled);
    int totalCampanas = _convocatorias.length;
    // Estimación: cada voluntario recoge en promedio 12 kg (sólo para que sea dinámico y parezca real).
    int kilosRecolectados = totalVoluntarios * 12; 

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Row(
            children: [
              Expanded(child: _buildKPICard('VOLUNTARIOS\nACTIVOS', '$totalVoluntarios', 'Suman en todas las playas', Colors.blue, Icons.people)),
              const SizedBox(width: 16),
              Expanded(child: _buildKPICard('CAMPAÑAS\nACTIVAS', '$totalCampanas', 'Playas en el registro', Colors.green, Icons.map, isSingleLineTitle: true)),
              const SizedBox(width: 16),
              Expanded(child: _buildKPICard('KILOS\nRECOLECTADOS', '~$kilosRecolectados', 'Total estimado', Colors.orange, Icons.scale)),
            ],
          );
        } else {
          return Column(
            children: [
              _buildKPICard('VOLUNTARIOS ACTIVOS', '$totalVoluntarios', 'Suman en todas las playas', Colors.blue, Icons.people, isSingleLineTitle: true),
              const SizedBox(height: 16),
              _buildKPICard('CAMPAÑAS ACTIVAS', '$totalCampanas', 'Playas en el registro', Colors.green, Icons.map, isSingleLineTitle: true),
              const SizedBox(height: 16),
              _buildKPICard('KILOS RECOLECTADOS', '~$kilosRecolectados', 'Total estimado', Colors.orange, Icons.scale, isSingleLineTitle: true),
            ],
          );
        }
      },
    );
  }

  Widget _buildKPICard(String title, String value, String subtitle, Color color, IconData icon, {bool isSingleLineTitle = false}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 0.5, height: isSingleLineTitle ? 1 : 1.3)),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(subtitle, style: TextStyle(color: Colors.black87, fontSize: 11, fontWeight: FontWeight.w600, height: 1.3)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConvocatoriasList() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Listado de Convocatorias', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.2)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                  child: const Text('Filtros', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.black12),
          ..._convocatorias.map((c) {
            return Column(
              children: [
                _buildConvocatoriaItem(
                  title: c.title,
                  subtitle: c.subtitle,
                  description: c.description,
                  totalSpots: c.totalSpots,
                  enrolled: c.enrolled,
                  color: c.color,
                  icon: c.icon,
                ),
                const Divider(height: 1, color: Colors.black12),
              ],
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildConvocatoriaItem({
    required String title,
    required String subtitle,
    required String description,
    required int totalSpots,
    required int enrolled,
    required Color color,
    required IconData icon,
  }) {
    double percentage = (totalSpots > 0 ? enrolled / totalSpots : 0.0).clamp(0.0, 1.0);
    
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent), // removes the borders of ExpansionTile
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12, height: 1.5)),
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 64), // align with title
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(description, style: const TextStyle(color: Colors.black87, fontSize: 13, height: 1.5)),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('INSCRITOS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 0.5)),
                              const SizedBox(height: 4),
                              Text('$enrolled / $totalSpots', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('${(percentage * 100).toInt()}% Ocupado', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 8,
                        width: double.infinity,
                        decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(4)),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: percentage,
                          child: Container(
                            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => _mostrarDetalles(context, title, subtitle, description, enrolled, totalSpots, icon, color),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          ),
                          child: const Text('Ver Detalles', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoAgregar(BuildContext context) {
    final titleController = TextEditingController(text: 'Limpieza de Playas - ');
    final subtitleController = TextEditingController();
    final descriptionController = TextEditingController();
    final spotsController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Container(
            width: 480,
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.waves, color: Color(0xFF2E7D32)),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Nueva Convocatoria',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20)),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.black54),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildInputField('Nombre de la Playa o Zona', titleController, Icons.map_outlined),
                const SizedBox(height: 16),
                _buildDatePickerField(context, 'Fecha y Hora (Seleccionar)', subtitleController),
                const SizedBox(height: 16),
                _buildInputField('Cupo Máximo (Voluntarios)', spotsController, Icons.people_outline, isNumber: true),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Describe las actividades y materiales que se ofrecerán...',
                    hintStyle: const TextStyle(color: Colors.black38),
                    filled: true,
                    fillColor: const Color(0xFFF7F9F8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.all(20),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      if (titleController.text.isNotEmpty && spotsController.text.isNotEmpty) {
                        final newConvocatoria = Convocatoria(
                          title: titleController.text,
                          subtitle: subtitleController.text.isEmpty ? 'Fechas por confirmarse' : subtitleController.text,
                          description: descriptionController.text.isEmpty ? 'Jornada de limpieza y recuperación de ecosistemas litorales.' : descriptionController.text,
                          totalSpots: int.tryParse(spotsController.text) ?? 100,
                          enrolled: 0, 
                          color: const Color(0xFF0EA5E9), 
                          icon: Icons.beach_access,
                        );
                        _addConvocatoria(newConvocatoria);
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0C2B20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Publicar Campaña', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputField(String hint, TextEditingController controller, IconData icon, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        prefixIcon: Icon(icon, color: Colors.black45),
        filled: true,
        fillColor: const Color(0xFFF7F9F8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }

  Widget _buildDatePickerField(BuildContext context, String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now().add(const Duration(days: 1)),
          firstDate: DateTime.now(),
          lastDate: DateTime(2030),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF0C2B20),
                  onPrimary: Colors.white,
                  onSurface: Colors.black,
                ),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null && context.mounted) {
          TimeOfDay? pickedTime = await showTimePicker(
            context: context,
            initialTime: const TimeOfDay(hour: 8, minute: 0),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: const ColorScheme.light(
                    primary: Color(0xFF0C2B20),
                  ),
                ),
                child: child!,
              );
            },
          );
          if (pickedTime != null) {
            String formattedDate = DateFormat('EEE, d MMM').format(pickedDate);
            String formattedTime = pickedTime.format(context);
            controller.text = '$formattedDate • $formattedTime';
          }
        }
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        prefixIcon: const Icon(Icons.calendar_month, color: Colors.black45),
        filled: true,
        fillColor: const Color(0xFFF7F9F8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }

  void _mostrarDetalles(BuildContext context, String title, String subtitle, String description, int enrolled, int totalSpots, IconData icon, Color color) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
                ),
                child: Center(
                  child: Icon(icon, size: 80, color: color),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
                                  child: const Text('ACTIVA', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(height: 12),
                                Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
                                const SizedBox(height: 8),
                                Text(subtitle, style: const TextStyle(fontSize: 16, color: Colors.black54)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(color: const Color(0xFFF0F2F5), borderRadius: BorderRadius.circular(16)),
                            child: Column(
                              children: [
                                Text('${(totalSpots > 0 ? (enrolled / totalSpots * 100) : 0).toInt()}%', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
                                const Text('Ocupación', style: TextStyle(fontSize: 12, color: Colors.black54)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      const Text('Descripción de la Campaña', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(description, style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.6)),
                      const SizedBox(height: 32),
                      const Text('Métricas de la Campaña', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(border: Border.all(color: Colors.black12), borderRadius: BorderRadius.circular(16)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.people_alt_outlined, color: Colors.black54),
                                  const SizedBox(height: 12),
                                  Text('$enrolled / $totalSpots', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  const Text('Voluntarios', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(border: Border.all(color: Colors.black12), borderRadius: BorderRadius.circular(16)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.scale_outlined, color: Colors.black54),
                                  const SizedBox(height: 12),
                                  Text('~${(enrolled * 12 / 1000).toStringAsFixed(1)} ton', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  const Text('Meta Recolección', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      const Text('Coordinación', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const CircleAvatar(backgroundColor: Color(0xFF0C2B20), child: Icon(Icons.person, color: Colors.white, size: 20)),
                        title: const Text('Administración Local', style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: const Text('Gobernación del Estado'),
                        trailing: IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: (){}),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: const Border(top: BorderSide(color: Colors.black12)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, color: Colors.black87),
                        label: const Text('Editar', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          elevation: 0,
                          side: const BorderSide(color: Colors.black26),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.share, color: Colors.white),
                        label: const Text('Compartir', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0C2B20),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
