import 'package:flutter/material.dart';

void main() => runApp(const PatientCareApp());

const navy = Color(0xFF142B4A);
const blue = Color(0xFF2364D2);
const teal = Color(0xFF18A999);
const pageBg = Color(0xFFF4F7FB);

class Patient {
  Patient(this.id, this.name, this.nik, this.phone, this.gender);
  final String id;
  String name, nik, phone, gender;
}

class Visit {
  Visit({required this.id, required this.patient, required this.clinic, required this.doctor,
    required this.date, required this.queue, this.status = 'Menunggu'});
  final String id, patient, clinic, doctor, date, queue;
  String status;
}

class PatientCareApp extends StatelessWidget {
  const PatientCareApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PatientCare',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true, scaffoldBackgroundColor: pageBg, colorScheme: ColorScheme.fromSeed(seedColor: blue),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: navy, elevation: 0),
      cardTheme: CardThemeData(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE6EBF2)))),
      inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: const BorderSide(color: Color(0xFFE0E7F0))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: const BorderSide(color: Color(0xFFE0E7F0)))),
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String role = 'Admin';
  final patients = <Patient>[
    Patient('PC-001','Andi Saputra','3174010101900001','081234567801','Laki-laki'),
    Patient('PC-002','Siti Rahma','3174010202950002','081234567802','Perempuan'),
    Patient('PC-003','Budi Santoso','3174010303880003','081234567803','Laki-laki'),
    Patient('PC-004','Dewi Lestari','3174010404990004','081234567804','Perempuan'),
  ];
  final clinics = const [
    ('Poli Umum','dr. Andi Wijaya','Senin–Jumat','08.00–12.00',20),
    ('Poli Gigi','drg. Maya Putri','Senin–Kamis','09.00–13.00',15),
    ('Poli Anak','dr. Rina Amelia','Senin, Rabu, Jumat','08.00–11.00',15),
    ('Poli Penyakit Dalam','dr. Bima Prakoso','Selasa–Jumat','10.00–14.00',12),
  ];
  late final visits = <Visit>[
    Visit(id:'REG-001',patient:'Andi Saputra',clinic:'Poli Umum',doctor:'dr. Andi Wijaya',date:today,queue:'A-001'),
    Visit(id:'REG-002',patient:'Siti Rahma',clinic:'Poli Gigi',doctor:'drg. Maya Putri',date:today,queue:'B-001',status:'Terverifikasi'),
    Visit(id:'REG-003',patient:'Budi Santoso',clinic:'Poli Anak',doctor:'dr. Rina Amelia',date:today,queue:'C-001',status:'Selesai'),
  ];
  static String get today => DateTime.now().toIso8601String().substring(0,10);
  String get pageTitle => ['Dashboard','Data Pasien','Pendaftaran','Antrean','Poli & Jadwal','Laporan'][tab];
  int get waiting => visits.where((v)=>v.date==today && v.status=='Menunggu').length;

  @override Widget build(BuildContext context) {
    final pages = <Widget>[
      dashboard(), patientPage(), registrationPage(), queuePage(), schedulePage(), reportPage()
    ];
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [Container(width:34,height:34,decoration:BoxDecoration(color:blue,borderRadius:BorderRadius.circular(10)),child:const Icon(Icons.local_hospital,color:Colors.white,size:20)),const SizedBox(width:10),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('PatientCare',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),Text(pageTitle,style:const TextStyle(fontSize:11,color:Colors.Colors.blueGrey))])]),
        actions: [PopupMenuButton<String>(initialValue:role,onSelected:(v)=>setState(()=>role=v),itemBuilder:(c)=>['Admin','Petugas Pendaftaran','Dokter','Pasien'].map((r)=>PopupMenuItem(value:r,child:Text(r))).toList(),child:Padding(padding:const EdgeInsets.symmetric(horizontal:12),child:Row(children:[const Icon(Icons.account_circle_outlined),const SizedBox(width:5),Text(role,style:const TextStyle(fontSize:12)),const Icon(Icons.arrow_drop_down)])))],
      ),
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected:(i)=>setState(()=>tab=i),
        destinations: const [
          NavigationDestination(icon:Icon(Icons.dashboard_outlined),label:'Beranda'),
          NavigationDestination(icon:Icon(Icons.people_outline),label:'Pasien'),
          NavigationDestination(icon:Icon(Icons.add_box_outlined),label:'Daftar'),
          NavigationDestination(icon:Icon(Icons.confirmation_number_outlined),label:'Antrean'),
          NavigationDestination(icon:Icon(Icons.medical_services_outlined),label:'Poli'),
        ],
      ),
    );
  }

  Widget pad(Widget child)=>Padding(padding:const EdgeInsets.all(16),child:child);
  Widget heading(String title,String subtitle,{Widget? action})=>Padding(padding:const EdgeInsets.fromLTRB(16,18,16,12),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:navy)),const SizedBox(height:3),Text(subtitle,style:const TextStyle(color:Colors.Colors.blueGrey,fontSize:12))])),if(action!=null) action]));
  Widget stat(String title,String value,IconData icon,Color color)=>Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:color,size:23),const SizedBox(height:13),Text(value,style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold,color:navy)),Text(title,style:const TextStyle(fontSize:11,color:Colors.Colors.blueGrey))])));
  Widget dashboard()=>ListView(children:[
    Container(margin:const EdgeInsets.all(16),padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(colors:[navy,blue]),borderRadius:BorderRadius.circular(17)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Selamat datang di PatientCare',style:TextStyle(color:Colors.white,fontSize:19,fontWeight:FontWeight.bold)),const SizedBox(height:5),const Text('Sistem informasi pelayanan pasien rawat jalan.',style:TextStyle(color:Color(0xFFD9E7FF))),const SizedBox(height:16),FilledButton.tonalIcon(onPressed:()=>setState(()=>tab=2),icon:const Icon(Icons.add),label:const Text('Buat Pendaftaran'))])),
    Padding(padding:const EdgeInsets.symmetric(horizontal:12),child:GridView.count(crossAxisCount:2,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),childAspectRatio:1.55,children:[stat('Total Pasien','${patients.length}',Icons.people,blue),stat('Kunjungan Hari Ini','${visits.where((v)=>v.date==today).length}',Icons.assignment,teal),stat('Antrean Menunggu','$waiting',Icons.hourglass_top,Colors.orange),stat('Poli Tersedia','${clinics.length}',Icons.local_hospital,blue)])),
    pad(Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Pendaftaran Terbaru',style:TextStyle(fontWeight:FontWeight.bold,color:navy,fontSize:16)),const SizedBox(height:10),...visits.take(4).map((v)=>visitTile(v,compact:true))])))),
    const Padding(padding:EdgeInsets.symmetric(horizontal:18),child:Text('Prototype akademik dengan data dummy. Bukan untuk pelayanan pasien sungguhan.',style:TextStyle(color:Colors.Colors.blueGrey,fontSize:11))),
    const SizedBox(height:20)
  ]);

  Widget patientPage()=>Column(children:[
    heading('Data Pasien','Kelola identitas pasien (data simulasi).',action:IconButton.filled(onPressed:()=>patientForm(),icon:const Icon(Icons.add))),
    Expanded(child:ListView(padding:const EdgeInsets.symmetric(horizontal:16),children:patients.map((p)=>Card(child:ListTile(leading:CircleAvatar(backgroundColor:const Color(0xFFEAF1FF),child:Text(p.name.substring(0,1),style:const TextStyle(color:blue))),title:Text(p.name,style:const TextStyle(fontWeight:FontWeight.w600)),subtitle:Text('${p.id} • ${p.phone}'),trailing:PopupMenuButton<String>(onSelected:(v){if(v=='edit')patientForm(p);if(v=='delete')setState(()=>patients.remove(p));},itemBuilder:(c)=>const [PopupMenuItem(value:'edit',child:Text('Edit')),PopupMenuItem(value:'delete',child:Text('Hapus'))])))).toList()))
  ]);

  Widget registrationPage()=>ListView(children:[
    heading('Pendaftaran Rawat Jalan','Isi formulir untuk membuat nomor antrean.'),
    pad(Card(child:Padding(padding:const EdgeInsets.all(16),child:RegistrationForm(patients:patients,clinics:clinics.map((c)=>c.$1).toList(),onSubmit:(p,c,d){final clinic=clinics.firstWhere((x)=>x.$1==c);final prefix=clinics.indexOf(clinic)==0?'A':clinics.indexOf(clinic)==1?'B':clinics.indexOf(clinic)==2?'C':'D';final n=visits.where((v)=>v.date==d&&v.clinic==c).length+1;final v=Visit(id:'REG-${DateTime.now().millisecondsSinceEpoch}',patient:p.name,clinic:c,doctor:clinic.$2,date:d,queue:'$prefix-${n.toString().padLeft(3,'0')}');setState(()=>visits.insert(0,v));ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Pendaftaran berhasil. Nomor antrean: ${v.queue}')));setState(()=>tab=3);}))))
  ]);

  Widget queuePage()=>Column(children:[
    heading('Antrean Pasien','Verifikasi kedatangan dan pantau status.'),
    Expanded(child:ListView(padding:const EdgeInsets.symmetric(horizontal:16),children:visits.map((v)=>visitTile(v)).toList()))
  ]);

  Widget visitTile(Visit v,{bool compact=false})=>Card(margin:const EdgeInsets.only(bottom:9),child:Padding(padding:const EdgeInsets.all(13),child:Row(children:[Container(width:58,height:55,decoration:BoxDecoration(color:const Color(0xFFEAF1FF),borderRadius:BorderRadius.circular(11)),child:Center(child:Text(v.queue,style:const TextStyle(color:blue,fontWeight:FontWeight.bold,fontSize:15)))),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(v.patient,style:const TextStyle(fontWeight:FontWeight.bold)),Text('${v.clinic} • ${v.doctor}',style:const TextStyle(fontSize:11,color:Colors.Colors.blueGrey)),if(!compact)Text(v.date,style:const TextStyle(fontSize:11,color:Colors.Colors.blueGrey)),const SizedBox(height:4),statusChip(v.status)])),if(!compact&&role!='Pasien')PopupMenuButton<String>(onSelected:(s){setState(()=>v.status=s);},itemBuilder:(c)=>const [PopupMenuItem(value:'Terverifikasi',child:Text('Verifikasi kedatangan')),PopupMenuItem(value:'Selesai',child:Text('Tandai selesai'))])])));

  Widget statusChip(String s){final c=s=='Selesai'?teal:s=='Terverifikasi'?Colors.orange:Colors.blueGrey;return Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:4),decoration:BoxDecoration(color:c.withOpacity(.10),borderRadius:BorderRadius.circular(20)),child:Text(s,style:TextStyle(color:c,fontSize:10,fontWeight:FontWeight.bold)));}

  Widget schedulePage() => ListView(
    children: [
      heading('Poli & Jadwal Dokter', 'Jadwal praktik simulasi Rumah Sakit X.'),
      ...clinics.map((c) => Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFEAF1FF),
              child: Icon(Icons.medical_services_outlined, color: blue),
            ),
            title: Text(c.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${c.$2}\\n${c.$3} • ${c.$4}'),
            isThreeLine: true,
            trailing: Text(
              'Kuota\\n${c.$5}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, color: blue),
            ),
          ),
        ),
      )),
      const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Jadwal ini hanya contoh dan harus dikonfirmasi dengan pihak rumah sakit.',
          style: TextStyle(fontSize: 11, color: Colors.blueGrey),
        ),
      ),
    ],
  );

  Widget reportPage()=>ListView(children:[heading('Laporan Administrasi','Ringkasan kunjungan dalam prototype.'),pad(GridView.count(crossAxisCount:2,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),childAspectRatio:1.55,children:[stat('Total Kunjungan','${visits.length}',Icons.assignment,blue),stat('Menunggu','${visits.where((v)=>v.status=='Menunggu').length}',Icons.hourglass_empty,Colors.orange),stat('Terverifikasi','${visits.where((v)=>v.status=='Terverifikasi').length}',Icons.verified,teal),stat('Selesai','${visits.where((v)=>v.status=='Selesai').length}',Icons.check_circle,teal)])),pad(const Card(child:Padding(padding:EdgeInsets.all(16),child:Text('Data laporan bersifat sementara dan hanya tersimpan selama aplikasi berjalan. Prototype belum menggunakan server atau database bersama.'))))]);

  Future<void> patientForm([Patient? p])async{
    final name=TextEditingController(text:p?.name??'');final nik=TextEditingController(text:p?.nik??'');final phone=TextEditingController(text:p?.phone??'');String gender=p?.gender??'Laki-laki';
    await showDialog(context:context,builder:(ctx)=>StatefulBuilder(builder:(ctx,setD)=>AlertDialog(title:Text(p==null?'Tambah Pasien':'Edit Pasien'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:name,decoration:const InputDecoration(labelText:'Nama lengkap')),const SizedBox(height:10),TextField(controller:nik,decoration:const InputDecoration(labelText:'NIK dummy')),const SizedBox(height:10),TextField(controller:phone,decoration:const InputDecoration(labelText:'Nomor telepon dummy')),const SizedBox(height:10),DropdownButtonFormField<String>(value:gender,decoration:const InputDecoration(labelText:'Jenis kelamin'),items:['Laki-laki','Perempuan'].map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(x)=>setD(()=>gender=x??gender))])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Batal')),FilledButton(onPressed:(){if(name.text.trim().isEmpty)return;setState((){if(p==null){patients.add(Patient('PC-${(patients.length+1).toString().padLeft(3,'0')}',name.text,nik.text,phone.text,gender));}else{p.name=name.text;p.nik=nik.text;p.phone=phone.text;p.gender=gender;}});Navigator.pop(ctx);},child:const Text('Simpan'))])));
  }
}

class RegistrationForm extends StatefulWidget{
  const RegistrationForm({super.key,required this.patients,required this.clinics,required this.onSubmit});
  final List<Patient> patients;final List<String> clinics;final void Function(Patient,String,String) onSubmit;
  @override State<RegistrationForm> createState()=>_RegistrationFormState();
}
class _RegistrationFormState extends State<RegistrationForm>{
  String? patient,clinic;DateTime date=DateTime.now();
  @override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const Text('Data Kunjungan',style:TextStyle(fontSize:16,fontWeight:FontWeight.bold,color:navy)),const SizedBox(height:15),
    DropdownButtonFormField<String>(value:patient,decoration:const InputDecoration(labelText:'Pilih pasien'),items:widget.patients.map((p)=>DropdownMenuItem(value:p.id,child:Text(p.name))).toList(),onChanged:(v)=>setState(()=>patient=v)),
    const SizedBox(height:13),DropdownButtonFormField<String>(value:clinic,decoration:const InputDecoration(labelText:'Poli tujuan'),items:widget.clinics.map((c)=>DropdownMenuItem(value:c,child:Text(c))).toList(),onChanged:(v)=>setState(()=>clinic=v)),
    const SizedBox(height:13),OutlinedButton.icon(onPressed:()async{final d=await showDatePicker(context:context,initialDate:date,firstDate:DateTime.now(),lastDate:DateTime.now().add(const Duration(days:90)));if(d!=null)setState(()=>date=d);},icon:const Icon(Icons.calendar_month),label:Text('Tanggal: ${date.day}/${date.month}/${date.year}')),
    const SizedBox(height:18),FilledButton.icon(onPressed:patient==null||clinic==null?null:(){final p=widget.patients.firstWhere((p)=>p.id==patient);widget.onSubmit(p,clinic!,date.toIso8601String().substring(0,10));},icon:const Icon(Icons.check),label:const Text('Buat Pendaftaran'))
  ]);
}
