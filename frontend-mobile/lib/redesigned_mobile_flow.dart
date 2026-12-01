import 'dart:async';
import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'services/sensor_service.dart';
import 'models/prediction_models.dart';
import 'dart:ui';

const _green = Color(0xFFB85C52);
const _deep = Color(0xFF71363D);
const _cream = Color(0xFFFFF7F3);
const _ink = Color(0xFF302629);

class SmarticFlow extends StatelessWidget {
  const SmarticFlow({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Smartic Agro', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: _cream,
      colorScheme: ColorScheme.fromSeed(seedColor: _green), fontFamily: 'Roboto'),
    home: const FlowWelcome(),
  );
}

class _Backdrop extends StatelessWidget {
  final Widget child; const _Backdrop({required this.child});
  @override Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter,end: Alignment.bottomCenter,colors:[Color(0xFFFFFCF8),Color(0xFFF8EAE5),Color(0xFFF1DCD7)])),
    child: Stack(children:[Positioned(top:-35,right:-25,child:Icon(Icons.eco,size:150,color:Color(0x33B85C52))),Positioned(bottom:-45,left:-35,child:Icon(Icons.grass,size:180,color:Color(0x337C4248))),SafeArea(child:child)]));
}

class _Brand extends StatelessWidget { final double size; const _Brand({this.size=42});
 @override Widget build(BuildContext context)=>Row(mainAxisSize:MainAxisSize.min,children:[Icon(Icons.energy_savings_leaf_rounded,color:_green,size:size),const SizedBox(width:7),Text('Smartic\nAgro',style:TextStyle(color:_deep,fontSize:size*.38,fontWeight:FontWeight.w900,height:.92))]); }

class FlowWelcome extends StatelessWidget {
  const FlowWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _Backdrop(
        child: Column(
          children: [
            const SizedBox(height: 34),
            const _Brand(size: 54),
            const Spacer(),
            const Text(
              'Grow Smarter,\nFarm Better!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 36, height: 1.0, fontWeight: FontWeight.w900, color: _deep),
            ),
            const SizedBox(height: 14),
            const Text(
              'Rekomendasi tanaman presisi\nuntuk pertanian masa depan',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 28),
            const Icon(Icons.agriculture_rounded, size: 180, color: _green),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 42),
              child: _PrimaryButton(
                text: 'Mulai Sekarang',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FlowLogin()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _PrimaryButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: _green,
            foregroundColor: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
          child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      );
}

class _AuthScaffold extends StatelessWidget {
  final String title, subtitle;
  final Widget form;

  const _AuthScaffold({required this.title, required this.subtitle, required this.form});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 720;
            return _Backdrop(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: isWide ? 24 : 18, vertical: 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 22, vertical: 30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.72),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white.withOpacity(.9), width: 1.2),
                        boxShadow: const [
                          BoxShadow(color: Color(0x1A71363D), blurRadius: 32, offset: Offset(0, 14)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const _Brand(size: 48),
                          const SizedBox(height: 24),
                          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: _ink)),
                          const SizedBox(height: 8),
                          Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, height: 1.45, color: Color(0xFF65575A))),
                          const SizedBox(height: 26),
                          form,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool secret;

  const _Field({required this.controller, required this.hint, required this.icon, this.secret = false});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 11),
        child: TextField(
          controller: controller,
          obscureText: secret,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.grey),
            hintText: hint,
            filled: true,
            fillColor: Colors.white.withOpacity(.8),
            contentPadding: const EdgeInsets.symmetric(vertical: 17),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );
}

class FlowLogin extends StatefulWidget {const FlowLogin({super.key});@override State<FlowLogin> createState()=>_FlowLoginState();}
class _FlowLoginState extends State<FlowLogin>{final email=TextEditingController(),pass=TextEditingController();bool busy=false;
 Future<void> submit()async{setState(()=>busy=true);final r=await AuthService().login(email.text.trim(),pass.text);if(!mounted)return;setState(()=>busy=false);if(r['success']==true)Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(_)=>const FlowHome()),(_)=>false);else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(r['message']??'Login gagal')));}
 @override Widget build(BuildContext context)=>_AuthScaffold(title:'Selamat Datang!',subtitle:'Masuk untuk melanjutkan perjalanan\nbersama Smartic Agro',form:Column(children:[_Field(controller:email,hint:'Email Address',icon:Icons.mail_outline),_Field(controller:pass,hint:'Password',icon:Icons.lock_outline,secret:true),Align(alignment:Alignment.centerRight,child:TextButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Gunakan fitur lupa password pada layanan akun.'))),child:const Text('Lupa password?',style:TextStyle(color:_deep)))),_PrimaryButton(text:busy?'Memproses...':'Masuk',onTap:busy?(){}:submit),const SizedBox(height:15),Row(mainAxisAlignment:MainAxisAlignment.center,children:[const Text('Belum punya akun? '),TextButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const FlowRegister())),child:const Text('Daftar di sini',style:TextStyle(color:_deep,fontWeight:FontWeight.bold)))]) ]));
}

class FlowRegister extends StatefulWidget {const FlowRegister({super.key});@override State<FlowRegister> createState()=>_FlowRegisterState();}
class _FlowRegisterState extends State<FlowRegister>{final name=TextEditingController(),email=TextEditingController(),pass=TextEditingController(),confirm=TextEditingController();bool busy=false;
 Future<void> submit()async{if(pass.text!=confirm.text){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Konfirmasi password tidak sama.')));return;}setState(()=>busy=true);final r=await AuthService().register(name.text.trim(),email.text.trim(),pass.text);if(!mounted)return;setState(()=>busy=false);if(r['success']==true)Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(_)=>const FlowHome()),(_)=>false);else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(r['message']??'Registrasi gagal')));}
 @override Widget build(BuildContext context)=>_AuthScaffold(title:'Daftar Akun',subtitle:'Bergabunglah dan wujudkan\npertanian lebih cerdas!',form:Column(children:[_Field(controller:name,hint:'Nama Lengkap',icon:Icons.person_outline),_Field(controller:email,hint:'Email Address',icon:Icons.mail_outline),_Field(controller:pass,hint:'Password',icon:Icons.lock_outline,secret:true),_Field(controller:confirm,hint:'Konfirmasi Password',icon:Icons.lock_outline,secret:true),_PrimaryButton(text:busy?'Memproses...':'Daftar',onTap:busy?(){}:submit),const SizedBox(height:12),TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Sudah punya akun? Masuk',style:TextStyle(color:_deep))) ]));
}

class FlowHome extends StatefulWidget {
  const FlowHome({super.key});

  @override
  State<FlowHome> createState() => _FlowHomeState();
}

class _FlowHomeState extends State<FlowHome> {
  String user = 'Pengguna';
  int tab = 0;
  List<Map<String, dynamic>> records = [];
  final _sensorService = SensorService();
  final _predictionService = PredictionService();
  SensorData? sensor;
  PredictionResult? recommendation;
  bool loading = false;
  bool predicting = false;
  DateTime updated = DateTime.now();
  Timer? sensorTimer;

  @override
  void initState() {
    super.initState();
    load();
    refreshSensor();
    sensorTimer = Timer.periodic(const Duration(seconds: 5), (_) => refreshSensor());
  }

  @override
  void dispose() {
    sensorTimer?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    final profile = await AuthService().getProfile();
    List<Map<String, dynamic>> parsed;
    try { parsed = await _sensorService.fetchSensorHistory(); } catch (_) { parsed = []; }

    if (!mounted) return;
    setState(() {
      final profileData = profile['data'];
      final accountName = profileData is Map ? (profileData['username'] ?? profileData['name']) : null;
      user = (profile['success'] == true && accountName != null && accountName.toString().trim().isNotEmpty)
          ? accountName.toString().trim()
          : 'Pengguna';
      records = parsed;
    });
  }

  Future<void> refreshSensor() async {
    if (loading) return;
    setState(() => loading = true);
    final latest = await _sensorService.fetchLatestSensorData();
    if (!mounted) return;
    setState(() { sensor = latest; loading = false; if (latest != null) updated = DateTime.now(); });
  }

  Future<void> getRecommendation() async {
    final current = sensor;
    if (current == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Menunggu pembacaan sensor dari perangkat')));
      return;
    }
    if (current.n == 0 && current.p == 0 && current.k == 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nilai NPK pada data terbaru server masih 0, jadi rekomendasi belum bisa dihitung.')));
      return;
    }
    setState(() { predicting = true; recommendation = null; });
    final result = await _predictionService.predict({
      'N': current.n, 'P': current.p, 'K': current.k,
      'temperature': current.temperature, 'humidity': current.humidity,
      'pH': current.pH, 'altitude': current.altitude,
    });
    if (!mounted) return;
    setState(() { predicting = false; recommendation = result; });
    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Rekomendasi belum tersedia. Periksa koneksi backend dan model.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: _Backdrop(child: tab == 0 ? home() : tab == 1 ? history() : detail()),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 58,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 12)],
          ),
          child: Row(children:[_nav(Icons.home_rounded, 'Home', 0),_nav(Icons.history_rounded, 'History', 1)]),
        ),
      ),
    );
  }

  Widget _nav(IconData i, String s, int n) => Expanded(
        child: InkWell(
          onTap: () { if (n == 1) load(); setState(() => tab = n); },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(i, color: tab == n ? _deep : Colors.grey),
              Text(s, style: TextStyle(color: tab == n ? _deep : Colors.grey, fontWeight: FontWeight.w700, fontSize: 12)),
            ],
          ),
        ),
      );

  Widget home() => SafeArea(
        child: RefreshIndicator(
          onRefresh: () async { await refreshSensor(); await load(); },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
            children: [
              Row(
                children: [
                  const _Brand(size: 38),
                  const Spacer(),
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tidak ada notifikasi baru.')),
                    ),
                    icon: const Icon(Icons.notifications_none_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Halo, $user!',style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900,color:_deep)),const Text('Kondisi lahan terkini',style:TextStyle(fontSize:14,color:_ink))])),_glass(child:Column(children:[Icon(Icons.cloud_done_rounded,color:sensor!=null?_green:Colors.orange),Text(sensor!=null?'Server aktif':'Memeriksa',style:const TextStyle(fontSize:10,fontWeight:FontWeight.w700))]))]),
              const SizedBox(height:20),
              Row(children:[const Icon(Icons.sensors_rounded,color:_green),const SizedBox(width:8),const Expanded(child:Text('Pemantauan Sensor',style:TextStyle(fontSize:19,fontWeight:FontWeight.w900,color:_deep))),IconButton(onPressed:loading?null:refreshSensor,icon:const Icon(Icons.refresh_rounded,color:_deep))]),
              Text('Pembaruan ${_timeAgo(updated)}',style:TextStyle(fontSize:12,color:_ink.withOpacity(.65))),
              const SizedBox(height:12),
              if (loading && sensor == null) const Padding(padding:EdgeInsets.all(34),child:Center(child:CircularProgressIndicator(color:_green)))
              else if (sensor == null) _glass(child:Column(children:[const Icon(Icons.sensors_off_rounded,size:36,color:_green),const SizedBox(height:8),const Text('Data sensor belum tersedia',style:TextStyle(fontWeight:FontWeight.w700)),TextButton.icon(onPressed:refreshSensor,icon:const Icon(Icons.refresh),label:const Text('Coba lagi'))]))
              else ...[
                _featuredMetric(Icons.thermostat_rounded,'Suhu Tanah',sensor!.temperature.toStringAsFixed(1),'°C'),
                const SizedBox(height:12),
                GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.3,children:[_metricCard(Icons.grass_rounded,'Nitrogen',sensor!.n.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.eco_rounded,'Fosfor',sensor!.p.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.spa_rounded,'Kalium',sensor!.k.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.science_rounded,'pH Tanah',sensor!.pH.toStringAsFixed(1),'pH'),_metricCard(Icons.water_drop_rounded,'Kelembapan',sensor!.humidity.toStringAsFixed(1),'%'),_metricCard(Icons.bolt_rounded,'EC',sensor!.ec.toStringAsFixed(0),'µS/cm')]),
                const SizedBox(height:18),
                const SizedBox(height:10),
                const Center(child:Text('Data tersinkron otomatis dari server Smartic Agro',textAlign:TextAlign.center,style:TextStyle(fontSize:11,fontWeight:FontWeight.w700,color:_deep))),
                const SizedBox(height:14),
                _glass(child:Row(children:[const Icon(Icons.location_on_outlined,color:_green),const SizedBox(width:8),Expanded(child:Text('${sensor!.latitude.toStringAsFixed(5)}, ${sensor!.longitude.toStringAsFixed(5)}',style:const TextStyle(fontWeight:FontWeight.w700,color:_deep))),Text('${sensor!.satellites} satelit',style:const TextStyle(fontSize:11,color:_ink))])),
                const SizedBox(height:18),
                OutlinedButton.icon(onPressed:()=>setState(()=>tab=2),icon:const Icon(Icons.open_in_full_rounded),label:const Text('Lihat Detail Kondisi Lahan'),style:OutlinedButton.styleFrom(foregroundColor:_deep,side:const BorderSide(color:_green),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(24)))),
                const SizedBox(height:24),
                const Text('Rekomendasi Tanaman',style:TextStyle(fontSize:20,fontWeight:FontWeight.w900,color:_deep)),
                const SizedBox(height:4),
                Text('Dihitung oleh model dari pembacaan sensor terbaru',style:TextStyle(fontSize:12,color:_ink.withOpacity(.7))),
                const SizedBox(height:12),
                if (recommendation == null)
                  _PrimaryButton(text:predicting?'Menganalisis kondisi tanah...':'Lihat Rekomendasi Tanaman',onTap:predicting?(){}:getRecommendation)
                else
                  _glass(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[const Icon(Icons.eco_rounded,color:_green,size:27),const SizedBox(width:10),Expanded(child:Text(recommendation!.crop,style:const TextStyle(fontSize:23,fontWeight:FontWeight.w900,color:_deep)))]),const SizedBox(height:3),Text('Kecocokan ${recommendation!.confidence.toStringAsFixed(1)}%',style:const TextStyle(fontWeight:FontWeight.w700,color:_green)),if(recommendation!.topCrops.length>1)...[const SizedBox(height:12),const Text('Pilihan lainnya',style:TextStyle(fontWeight:FontWeight.w800,color:_deep)),const SizedBox(height:6),...recommendation!.topCrops.skip(1).take(4).map((crop)=>Padding(padding:const EdgeInsets.symmetric(vertical:3),child:Row(children:[const Icon(Icons.grass_rounded,size:16,color:_green),const SizedBox(width:8),Expanded(child:Text(crop.crop,style:const TextStyle(color:_ink))),Text('${crop.probability.toStringAsFixed(1)}%',style:const TextStyle(fontWeight:FontWeight.w700,color:_deep))])))] ])),
                if (recommendation != null) TextButton.icon(onPressed:predicting?null:getRecommendation,icon:const Icon(Icons.refresh_rounded),label:const Text('Hitung ulang rekomendasi'),style:TextButton.styleFrom(foregroundColor:_deep)),
              ],
            ],
          ),
        ),
      );

  Widget _glass({required Widget child}) => ClipRRect(borderRadius:BorderRadius.circular(24),child:BackdropFilter(filter:ImageFilter.blur(sigmaX:16,sigmaY:16),child:Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:Colors.white.withOpacity(.48),borderRadius:BorderRadius.circular(24),border:Border.all(color:Colors.white.withOpacity(.85),width:1.2),boxShadow:const[BoxShadow(color:Color(0x184F3035),blurRadius:18,offset:Offset(0,8))]),child:child)));

  Widget _metricCard(IconData icon,String title,String value,String unit)=>InkWell(onTap:()=>setState(()=>tab=2),borderRadius:BorderRadius.circular(22),child:_glass(child:SizedBox(width:double.infinity,child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:_green,size:21),const SizedBox(height:8),Text(title,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700,color:_ink)),const SizedBox(height:3),Text(value,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900,color:_deep)),Text(unit,style:TextStyle(fontSize:10,color:_ink.withOpacity(.65)))]))));

  Widget _featuredMetric(IconData icon,String title,String value,String unit)=>_glass(child:Row(children:[Container(width:52,height:52,decoration:BoxDecoration(color:Colors.white.withOpacity(.62),shape:BoxShape.circle),child:Icon(icon,color:_green,size:28)),const SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:13,fontWeight:FontWeight.w700,color:_ink)),Text(value,style:const TextStyle(fontSize:34,fontWeight:FontWeight.w900,color:_deep,height:1.1))])),Text(unit,style:const TextStyle(fontSize:15,fontWeight:FontWeight.w700,color:_deep))]));

  String _timeAgo(DateTime t){final d=DateTime.now().difference(t);if(d.inSeconds<60)return 'baru saja';if(d.inMinutes<60)return '${d.inMinutes} menit lalu';return '${d.inHours} jam lalu';}

  Widget detail()=>SafeArea(child:sensor==null?Center(child:TextButton.icon(onPressed:refreshSensor,icon:const Icon(Icons.refresh),label:const Text('Muat data sensor'))):ListView(padding:const EdgeInsets.fromLTRB(18,16,18,24),children:[Row(children:[IconButton(onPressed:()=>setState(()=>tab=0),icon:const Icon(Icons.arrow_back_rounded,color:_deep)),const Expanded(child:Text('Detail Kondisi Lahan',style:TextStyle(fontSize:21,fontWeight:FontWeight.w900,color:_deep)))]),_glass(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('DATA SENSOR',style:TextStyle(letterSpacing:1.5,fontSize:11,fontWeight:FontWeight.w800,color:_green)),const SizedBox(height:6),Text('${sensor!.temperature.toStringAsFixed(1)}°C',style:const TextStyle(fontSize:38,fontWeight:FontWeight.w900,color:_deep)),const Text('Ringkasan kondisi tanah saat pengukuran'),const SizedBox(height:8),Row(children:[Icon(Icons.circle,size:9,color:sensor!.mqttStatus.toUpperCase()=='CONNECTED'?_green:Colors.orange),const SizedBox(width:6),Text(sensor!.mqttStatus,style:const TextStyle(fontWeight:FontWeight.w700,color:_deep))])])),const SizedBox(height:14),GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.25,children:[_metricCard(Icons.grass,'Nitrogen (N)',sensor!.n.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.eco,'Fosfor (P)',sensor!.p.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.spa,'Kalium (K)',sensor!.k.toStringAsFixed(0),'mg/kg'),_metricCard(Icons.science,'pH Tanah',sensor!.pH.toStringAsFixed(1),'pH'),_metricCard(Icons.thermostat,'Suhu Tanah',sensor!.temperature.toStringAsFixed(1),'°C'),_metricCard(Icons.water_drop,'Kelembapan Tanah',sensor!.humidity.toStringAsFixed(1),'%'),_metricCard(Icons.bolt,'Electrical Conductivity',sensor!.ec.toStringAsFixed(0),'µS/cm')]),const SizedBox(height:12),_glass(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Lokasi GPS & waktu pengukuran',style:TextStyle(fontWeight:FontWeight.w900,color:_deep)),const SizedBox(height:10),Row(children:[const Icon(Icons.location_on_outlined,color:_green),const SizedBox(width:8),Expanded(child:Text('${sensor!.latitude.toStringAsFixed(6)}, ${sensor!.longitude.toStringAsFixed(6)}',style:const TextStyle(color:_deep,fontWeight:FontWeight.w700)))]),const SizedBox(height:7),Text(DateTime.fromMillisecondsSinceEpoch((sensor!.timestamp*1000).round()).toLocal().toString(),style:const TextStyle(fontSize:12,color:_ink))]))]));

  Widget history() => SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
              child: Row(
                children: [
                  const Expanded(child: Text('Histori Pembacaan Sensor', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: _deep))),
                  IconButton(onPressed: load, icon: const Icon(Icons.refresh_rounded, color: _deep), tooltip: 'Muat ulang histori'),
                ],
              ),
            ),
            Expanded(
              child: records.isEmpty
                  ? Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.history_rounded, size: 48, color: _green),
                      const SizedBox(height: 12),
                      const Text('Belum ada pembacaan tersimpan', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w800, color: _deep)),
                      const SizedBox(height: 6),
                      const Text('Histori terisi otomatis dari pembacaan yang masuk ke server Smartic Agro.', textAlign: TextAlign.center, style: TextStyle(color: _ink)),
                      const SizedBox(height: 12),
                      TextButton.icon(onPressed: () => setState(() => tab = 0), icon: const Icon(Icons.home_rounded), label: const Text('Kembali ke Home')),
                    ])))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: records.length,
                      itemBuilder: (c, i) {
                        final x = records[i];
                        final time = DateTime.tryParse('${x['created_at'] ?? ''}')?.toLocal();
                        final timeLabel = time == null ? 'Waktu tidak tersedia' : '${time.day.toString().padLeft(2, '0')}/${time.month.toString().padLeft(2, '0')}/${time.year} • ${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                        return Padding(padding: const EdgeInsets.only(bottom: 12), child: _glass(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [const Icon(Icons.sensors_rounded, color: _green), const SizedBox(width: 8), Expanded(child: Text(timeLabel, style: const TextStyle(fontWeight: FontWeight.w800, color: _deep)))]),
                          const SizedBox(height: 10),
                          Text('N ${x['nitrogen'] ?? '-'} • P ${x['phosphorus'] ?? '-'} • K ${x['potassium'] ?? '-'} mg/kg', style: const TextStyle(fontWeight: FontWeight.w700, color: _ink)),
                          const SizedBox(height: 5),
                          Text('pH ${x['ph'] ?? '-'}  •  Suhu ${x['temperature'] ?? '-'}°C  •  Kelembapan ${x['humidity'] ?? '-'}%  •  EC ${x['ec'] ?? '-'} µS/cm', style: const TextStyle(fontSize: 12, color: _ink)),
                          const SizedBox(height: 5),
                          Text('GPS ${x['latitude'] ?? '-'}, ${x['longitude'] ?? '-'}', style: const TextStyle(fontSize: 11, color: _green)),
                        ])));
                      },
                    ),
            ),
          ],
        ),
      );
}
