import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _supabaseUrl = 'https://edklqrzrdqtwaqrrfqvb.supabase.co';
const _supabasePublishableKey =
    'sb_publishable_Oc2ev0OB7CTSd-ZqwhS5Bw_7QxMq632';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: _supabaseUrl,
    publishableKey: _supabasePublishableKey,
  );
  runApp(const UnratoApp());
}

class UnratoApp extends StatelessWidget {
  const UnratoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UnRato',
      debugShowCheckedModeBanner: false,
      locale: const Locale('es'),
      supportedLocales: const [Locale('es')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE5664F),
          primary: const Color(0xFFE5664F),
          secondary: const Color(0xFF54244C),
          surface: const Color(0xFFFFF8F5),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE9DCD7)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE9DCD7)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5664F), width: 1.5),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

const _plum = Color(0xFF54244C);
const _coral = Color(0xFFE5664F);
const _muted = Color(0xFF756A70);
const _interests = <String>[
  'Música',
  'Comida',
  'Aire libre',
  'Arte',
  'Deportes',
  'Juegos',
  'Café',
  'Baile',
  'Viajes',
];

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 34,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    const _Logo(),
                    const SizedBox(height: 14),
                    const _WelcomeIllustration(),
                    const SizedBox(height: 20),
                    const Text(
                      '¡Bienvenido a UnRato!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _plum,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Descubre planes geniales, conoce gente afín y vive nuevas experiencias en tu ciudad.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _muted,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    _PrimaryButton(
                      label: 'Comenzar',
                      onPressed:
                          () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const LoginScreen(),
                            ),
                          ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          '¿Ya tienes cuenta?',
                          style: TextStyle(color: _muted, fontSize: 12),
                        ),
                        TextButton(
                          onPressed:
                              () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const LoginScreen(),
                                ),
                              ),
                          style: TextButton.styleFrom(
                            foregroundColor: _plum,
                            padding: const EdgeInsets.symmetric(horizontal: 7),
                            textStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: const Text('Iniciar sesión'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: TextStyle(
          color: _plum,
          fontSize: 34,
          fontWeight: FontWeight.w900,
          letterSpacing: -2,
        ),
        children: [
          TextSpan(text: 'unrato'),
          TextSpan(
            text: '·',
            style: TextStyle(color: _coral, fontSize: 42, height: 0.6),
          ),
        ],
      ),
    );
  }
}

class _WelcomeIllustration extends StatelessWidget {
  const _WelcomeIllustration();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: SizedBox(
        height: 250,
        width: double.infinity,
        child: CustomPaint(
          painter: _CityIllustrationPainter(),
          child: const Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Icon(Icons.auto_awesome, color: Colors.white, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}

class _CityIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 360, size.height / 250);
    final paint = Paint()..style = PaintingStyle.fill;

    paint.shader = const LinearGradient(
      colors: [Color(0xFFF9B9A5), Color(0xFFFFD88A), Color(0xFFFAE3C9)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ).createShader(const Rect.fromLTWH(0, 0, 360, 250));
    canvas.drawRect(const Rect.fromLTWH(0, 0, 360, 250), paint);
    paint.shader = null;

    paint.color = const Color(0xFFFFF0B4);
    canvas.drawCircle(const Offset(278, 79), 34, paint);

    final hills =
        Path()
          ..moveTo(0, 153)
          ..lineTo(75, 96)
          ..lineTo(128, 142)
          ..lineTo(206, 75)
          ..lineTo(315, 156)
          ..lineTo(360, 119)
          ..lineTo(360, 205)
          ..lineTo(0, 205)
          ..close();
    paint.color = const Color(0xFFBF7B83);
    canvas.drawPath(hills, paint);
    final farHill =
        Path()
          ..moveTo(0, 174)
          ..lineTo(95, 119)
          ..lineTo(154, 164)
          ..lineTo(246, 115)
          ..lineTo(360, 172)
          ..lineTo(360, 220)
          ..lineTo(0, 220)
          ..close();
    paint.color = const Color(0xFF8A526F);
    canvas.drawPath(farHill, paint);

    final buildingColors = [
      const Color(0xFF80506B),
      const Color(0xFF714564),
      const Color(0xFF9B5B69),
    ];
    final buildings = [
      const Rect.fromLTWH(8, 138, 30, 66),
      const Rect.fromLTWH(42, 127, 24, 77),
      const Rect.fromLTWH(68, 148, 29, 56),
      const Rect.fromLTWH(98, 134, 20, 70),
      const Rect.fromLTWH(294, 137, 27, 67),
      const Rect.fromLTWH(324, 121, 30, 83),
      const Rect.fromLTWH(274, 157, 17, 47),
    ];
    for (var i = 0; i < buildings.length; i++) {
      paint.color = buildingColors[i % buildingColors.length];
      canvas.drawRect(buildings[i], paint);
      paint.color = const Color(0xFFFFD995);
      final rect = buildings[i];
      for (var y = rect.top + 10; y < rect.bottom - 8; y += 16) {
        canvas.drawRect(Rect.fromLTWH(rect.left + 7, y, 4, 5), paint);
        if (rect.width > 24) {
          canvas.drawRect(Rect.fromLTWH(rect.left + 17, y, 4, 5), paint);
        }
      }
    }
    paint.color = const Color(0xFFFFE6B8);
    canvas.drawRect(const Rect.fromLTWH(0, 197, 360, 53), paint);

    _drawPerson(
      canvas,
      paint,
      const Offset(47, 166),
      22,
      const Color(0xFFE86C4E),
      const Color(0xFF6D382E),
      -0.1,
    );
    _drawPerson(
      canvas,
      paint,
      const Offset(112, 160),
      25,
      const Color(0xFF4F8E83),
      const Color(0xFF503047),
      0.08,
    );
    _drawPerson(
      canvas,
      paint,
      const Offset(178, 166),
      24,
      const Color(0xFFE8A44F),
      const Color(0xFF402C38),
      -0.08,
    );
    _drawPerson(
      canvas,
      paint,
      const Offset(248, 157),
      28,
      const Color(0xFFE98B83),
      const Color(0xFF4C302E),
      0.07,
    );
    _drawPerson(
      canvas,
      paint,
      const Offset(315, 171),
      21,
      const Color(0xFF7C5991),
      const Color(0xFF483137),
      -0.06,
    );
    canvas.restore();
  }

  void _drawPerson(
    Canvas canvas,
    Paint paint,
    Offset center,
    double radius,
    Color shirt,
    Color hair,
    double tilt,
  ) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(tilt);
    paint.color = shirt;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(0, radius * 2.15),
          width: radius * 2.65,
          height: radius * 2.8,
        ),
        Radius.circular(radius),
      ),
      paint,
    );
    paint.color = const Color(0xFFE9A47C);
    canvas.drawCircle(Offset(0, -radius * 0.15), radius, paint);
    paint.color = hair;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(0, -radius * 0.2), radius: radius * 1.05),
      3.14,
      3.14,
      true,
      paint,
    );
    paint.color = const Color(0xFF422B35);
    canvas.drawCircle(Offset(-radius * 0.34, -radius * 0.1), 1.5, paint);
    canvas.drawCircle(Offset(radius * 0.34, -radius * 0.1), 1.5, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.registrationMessage});

  final String? registrationMessage;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const SignedInScreen()),
      );
    } on AuthException catch (error) {
      _showMessage(error.message);
    } catch (error) {
      _showMessage('No se pudo iniciar sesión. Inténtalo de nuevo.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: _plum));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
          color: _plum,
        ),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Logo(),
                    const SizedBox(height: 25),
                    const Text(
                      '¡Qué bueno verte!',
                      style: TextStyle(
                        color: _plum,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Inicia sesión y encuentra tu próximo plan.',
                      style: TextStyle(color: _muted, fontSize: 14),
                    ),
                    if (widget.registrationMessage != null) ...[
                      const SizedBox(height: 18),
                      _InfoBanner(message: widget.registrationMessage!),
                    ],
                    const SizedBox(height: 25),
                    const _FieldLabel('Correo electrónico'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      decoration: const InputDecoration(
                        hintText: 'tu@correo.com',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        if (email.isEmpty) {
                          return 'Escribe tu correo electrónico';
                        }
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(email)) {
                          return 'Escribe un correo válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    const _FieldLabel('Contraseña'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      onFieldSubmitted: (_) => _signIn(),
                      decoration: InputDecoration(
                        hintText: 'Tu contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed:
                              () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator:
                          (value) =>
                              (value == null || value.isEmpty)
                                  ? 'Escribe tu contraseña'
                                  : null,
                    ),
                    const SizedBox(height: 24),
                    _PrimaryButton(
                      label: 'Iniciar sesión',
                      isLoading: _isLoading,
                      onPressed: _signIn,
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          '¿Aún no tienes cuenta?',
                          style: TextStyle(color: _muted, fontSize: 13),
                        ),
                        TextButton(
                          onPressed:
                              () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const RegisterScreen(),
                                ),
                              ),
                          style: TextButton.styleFrom(
                            foregroundColor: _plum,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: const Text('Regístrate'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  DateTime? _birthDate;
  String? _gender;
  final Set<String> _selectedInterests = {};
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _selectBirthDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year, now.month, now.day),
      locale: const Locale('es'),
      helpText: 'Selecciona tu fecha de nacimiento',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (date != null) setState(() => _birthDate = date);
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    if (_birthDate == null) {
      _showMessage('Selecciona tu fecha de nacimiento.');
      return;
    }
    if (_gender == null) {
      _showMessage('Selecciona tu género.');
      return;
    }
    if (_selectedInterests.isEmpty) {
      _showMessage('Elige al menos un interés.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        data: {
          'first_name': _nameController.text.trim(),
          'last_name': _lastNameController.text.trim(),
          'birth_date': _birthDate!.toIso8601String().split('T').first,
          'gender': _gender,
          'interests': _selectedInterests.toList(),
        },
      );
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder:
              (_) => const LoginScreen(
                registrationMessage:
                    '¡Registro listo! Ya puedes iniciar sesión. Si hace falta, confirma tu correo primero.',
              ),
        ),
        (route) => route.isFirst,
      );
    } on AuthException catch (error) {
      _showMessage(error.message);
    } catch (error) {
      _showMessage('No se pudo completar el registro. Inténtalo de nuevo.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: _plum));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
          color: _plum,
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Logo(),
                    const SizedBox(height: 20),
                    const Text(
                      'Crea tu cuenta',
                      style: TextStyle(
                        color: _plum,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Cuéntanos un poco de ti para encontrar planes a tu medida.',
                      style: TextStyle(color: _muted, height: 1.4),
                    ),
                    const SizedBox(height: 22),
                    const _FieldLabel('Nombre'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'Tu nombre',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: _requiredValidator,
                    ),
                    const SizedBox(height: 16),
                    const _FieldLabel('Apellido'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _lastNameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'Tu apellido',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: _requiredValidator,
                    ),
                    const SizedBox(height: 16),
                    const _FieldLabel('Fecha de nacimiento'),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: _selectBirthDate,
                      borderRadius: BorderRadius.circular(14),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.calendar_today_outlined),
                          suffixIcon: Icon(Icons.arrow_drop_down),
                        ),
                        child: Text(
                          _birthDate == null
                              ? 'Selecciona una fecha'
                              : '${_birthDate!.day.toString().padLeft(2, '0')}/${_birthDate!.month.toString().padLeft(2, '0')}/${_birthDate!.year}',
                          style: TextStyle(
                            color: _birthDate == null ? _muted : _plum,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _FieldLabel('Género'),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _gender,
                      decoration: const InputDecoration(
                        hintText: 'Selecciona una opción',
                        prefixIcon: Icon(Icons.wc_outlined),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Mujer', child: Text('Mujer')),
                        DropdownMenuItem(
                          value: 'Hombre',
                          child: Text('Hombre'),
                        ),
                        DropdownMenuItem(
                          value: 'No binario',
                          child: Text('No binario'),
                        ),
                        DropdownMenuItem(
                          value: 'Prefiero no decirlo',
                          child: Text('Prefiero no decirlo'),
                        ),
                        DropdownMenuItem(value: 'Otro', child: Text('Otro')),
                      ],
                      onChanged: (value) => setState(() => _gender = value),
                    ),
                    const SizedBox(height: 18),
                    const _FieldLabel('Correo electrónico'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'tu@correo.com',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        if (email.isEmpty) {
                          return 'Escribe tu correo electrónico';
                        }
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(email)) {
                          return 'Escribe un correo válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    const _FieldLabel('Contraseña'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: 'Mínimo 6 caracteres',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed:
                              () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Escribe una contraseña';
                        }
                        if (value.length < 6) {
                          return 'Usa al menos 6 caracteres';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 22),
                    const _FieldLabel('¿Qué te gusta hacer?'),
                    const SizedBox(height: 4),
                    const Text(
                      'Elige uno o más intereses',
                      style: TextStyle(color: _muted, fontSize: 12),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children:
                          _interests.map((interest) {
                            final selected = _selectedInterests.contains(
                              interest,
                            );
                            return FilterChip(
                              label: Text(interest),
                              selected: selected,
                              showCheckmark: false,
                              onSelected:
                                  (value) => setState(() {
                                    if (value) {
                                      _selectedInterests.add(interest);
                                    } else {
                                      _selectedInterests.remove(interest);
                                    }
                                  }),
                              selectedColor: const Color(0xFFF8DED8),
                              side: BorderSide(
                                color:
                                    selected ? _coral : const Color(0xFFE9DCD7),
                              ),
                              labelStyle: TextStyle(
                                color: selected ? _plum : _muted,
                                fontWeight:
                                    selected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                              ),
                            );
                          }).toList(),
                    ),
                    const SizedBox(height: 25),
                    _PrimaryButton(
                      label: 'Crear cuenta',
                      isLoading: _isLoading,
                      onPressed: _signUp,
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text(
                        'Ya tengo cuenta · Iniciar sesión',
                        style: TextStyle(
                          color: _plum,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }
}

class SignedInScreen extends StatelessWidget {
  const SignedInScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    try {
      await Supabase.instance.client.auth.signOut();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (route) => false,
      );
    } on AuthException catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo cerrar sesión.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final firstName = user?.userMetadata?['first_name'] as String?;
    return Scaffold(
      appBar: AppBar(
        title: const _Logo(),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.celebration_outlined, size: 64, color: _coral),
              const SizedBox(height: 20),
              Text(
                firstName == null ? '¡Ya estás dentro!' : '¡Hola, $firstName!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: _plum,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Muy pronto encontrarás aquí planes geniales para compartir.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _coral,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _coral.withValues(alpha: 0.65),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        child:
            isLoading
                ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                : Text(label),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: _plum,
        fontWeight: FontWeight.w700,
        fontSize: 13,
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4E7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, color: Color(0xFF427A43)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF315D33),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
