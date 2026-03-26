import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main_navigation_screen.dart';

enum RegisterRole { user, company, government }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  RegisterRole _selectedRole = RegisterRole.company;
  
  // User controllers
  final _userNameController = TextEditingController();
  final _userEmailController = TextEditingController();
  final _userPasswordController = TextEditingController();
  
  // Company controllers
  final _companyNameController = TextEditingController();
  final _companyIdController = TextEditingController(); // RUC/NIT
  final _companyEmailController = TextEditingController();
  final _companyPasswordController = TextEditingController();
  String? _selectedIndustry;

  // Gov controllers
  final _govEntityController = TextEditingController();
  final _govCodeController = TextEditingController(); // Código institucional
  final _govEmailController = TextEditingController();
  final _govPasswordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _userNameController.dispose();
    _userEmailController.dispose();
    _userPasswordController.dispose();
    _companyNameController.dispose();
    _companyIdController.dispose();
    _companyEmailController.dispose();
    _companyPasswordController.dispose();
    _govEntityController.dispose();
    _govCodeController.dispose();
    _govEmailController.dispose();
    _govPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return Row(
                children: [
                  Expanded(child: _buildDecorativePanel()),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 500),
                        child: _buildForm(context),
                      ),
                    ),
                  ),
                ],
              );
            }
            return _buildForm(context);
          },
        ),
      ),
    );
  }

  Widget _buildDecorativePanel() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1B5E20), Color(0xFF0C2B20)],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.eco, size: 80, color: Colors.white),
              SizedBox(height: 24),
              Text(
                'Únete a la Red Verde',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              SizedBox(height: 16),
              Text(
                'Integra tus operaciones en nuestra plataforma de trazabilidad de residuos líder.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.white70, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Únete a EcoTrack',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Selecciona qué tipo de perfil deseas crear.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 24),
                
                _buildRoleSelector(),
                
                const SizedBox(height: 32),

                // Form Fields
                if (_selectedRole == RegisterRole.user) _buildUserFields(),
                if (_selectedRole == RegisterRole.company) _buildCompanyFields(),
                if (_selectedRole == RegisterRole.government) _buildGovFields(),
                
                const SizedBox(height: 40),
                
                // Register Button
                Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF388E3C), Color(0xFF4CA550)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                        // Action to register based on role
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MainNavigationScreen(userRole: _selectedRole),
                          ),
                          (route) => false,
                        );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text(
                      'Crear Cuenta',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Login link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '¿Ya tienes una cuenta?',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // Goes back to LoginScreen
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF2E7D32),
                      ),
                      child: const Text(
                        'Iniciar Sesión',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
  }

  Widget _buildRoleSelector() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(child: _buildRoleTab('Empresa', RegisterRole.company, Icons.business)),
          Expanded(child: _buildRoleTab('Gobierno', RegisterRole.government, Icons.account_balance)),
        ],
      ),
    );
  }

  Widget _buildRoleTab(String title, RegisterRole role, IconData icon) {
    bool isSelected = _selectedRole == role;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = role;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : Colors.black54,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          controller: _userNameController,
          label: 'Nombre completo',
          hint: 'Ingresa tu nombre',
          icon: Icons.person_outline,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _userEmailController,
          label: 'Correo electrónico',
          hint: 'tu@email.com',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        _buildPasswordField(_userPasswordController),
      ],
    );
  }

  Widget _buildCompanyFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          controller: _companyNameController,
          label: 'Razón Social / Nombre de Empresa',
          hint: 'Ej. EcoEmpresa S.A.',
          icon: Icons.business_outlined,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _companyIdController,
          label: 'Identificación (RUC/NIT)',
          hint: 'Ingresa el número tributario',
          icon: Icons.badge_outlined,
        ),
        const SizedBox(height: 20),
        _buildIndustryDropdown(),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _companyEmailController,
          label: 'Correo corporativo',
          hint: 'contacto@empresa.com',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        _buildPasswordField(_companyPasswordController),
      ],
    );
  }

  Widget _buildGovFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          controller: _govEntityController,
          label: 'Entidad Gubernamental',
          hint: 'Ej. Ministerio de Medio Ambiente',
          icon: Icons.account_balance_outlined,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _govCodeController,
          label: 'Código Institucional',
          hint: 'Código de registro oficial',
          icon: Icons.verified_user_outlined,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          controller: _govEmailController,
          label: 'Correo oficial',
          hint: 'contacto@gob.pe',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        _buildPasswordField(_govPasswordController),
      ],
    );
  }

  Widget _buildPasswordField(TextEditingController controller) {
    return _buildTextField(
      controller: controller,
      label: 'Contraseña',
      hint: 'Mínimo 8 caracteres',
      icon: Icons.lock_outline,
      obscureText: _obscurePassword,
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: Colors.black54,
        ),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      ),
    );
  }

  Widget _buildIndustryDropdown() {
    final industries = ['Agricultura', 'Manufactura', 'Tecnología', 'Logística', 'Comercio', 'Otro'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rubro de la Empresa',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: DropdownButtonFormField<String>(
            value: _selectedIndustry,
            hint: const Text('Selecciona el rubro', style: TextStyle(color: Colors.black38)),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.black45),
            dropdownColor: Colors.white,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.category_outlined, color: Colors.black45, size: 22),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            items: industries.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value, style: const TextStyle(fontSize: 15, color: Colors.black87)),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedIndustry = newValue;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.black38),
              prefixIcon: Icon(icon, color: Colors.black45, size: 22),
              suffixIcon: suffixIcon,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}
