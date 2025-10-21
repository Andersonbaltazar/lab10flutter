import 'package:flutter/material.dart';

class HomeMobile extends StatelessWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _banner(t),
              const SizedBox(height: 18),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('Tendencias', style: t.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w600))),
              const SizedBox(height: 8),
              SizedBox(height: 150, child: ListView(scrollDirection: Axis.horizontal, children: [
                const SizedBox(width: 4),
                _poster(remote: 'https://images.unsplash.com/photo-1542204165-5d6d4b5d9a2b?q=80&w=400&auto=format&fit=crop&crop=entropy'),
                const SizedBox(width: 10),
                _poster(remote: 'https://images.unsplash.com/photo-1509395176047-4a66953fd231?q=80&w=400&auto=format&fit=crop&crop=entropy'),
                const SizedBox(width: 10),
                _poster(asset: 'assets/images/local_poster1.jpg'),
                const SizedBox(width: 10),
                _poster(asset: 'assets/images/local_poster2.jpg'),
                const SizedBox(width: 8),
              ])),
              const SizedBox(height: 18),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('Más motivos para unirte', style: t.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600))),
              const SizedBox(height: 8),
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.2,
                children: [
                  _reason('Disfruta en tu TV', 'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV, y más.', asset: 'assets/images/local_card1.jpg'),
                  _reason('Descarga tus series', 'Guarda tu contenido favorito y siempre tendrás algo para ver.', asset: 'assets/images/local_card1.jpg'),
                  _reason('Disfruta donde quieras', 'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.'),
                  _reason('Crea perfiles para niños', 'Espacio diseñado exclusivamente para ellos, gratis con tu membresía.'),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _banner(TextTheme t) => Card(
        color: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.hardEdge,
        child: Stack(alignment: Alignment.center, children: [
          Image.network('https://images.unsplash.com/photo-1524985069026-dd778a71c7b4?q=80&w=1200&auto=format&fit=crop&crop=entropy', height: 220, width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[800])),
          Container(height: 220, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black.withOpacity(0.6), Colors.black.withOpacity(0.2)], begin: Alignment.bottomCenter, end: Alignment.topCenter))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('Películas y series', style: t.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
              const SizedBox(height: 6),
              Text('ilimitadas y mucho más', textAlign: TextAlign.center, style: t.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28)),
              const SizedBox(height: 8),
              Text('A partir de S/ 28.90. Cancela cuando quieras.', style: t.bodyMedium?.copyWith(color: Colors.white70)),
              const SizedBox(height: 12),
              SizedBox(height: 44, child: Row(children: [Expanded(child: TextField(style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Email', hintStyle: TextStyle(color: Colors.white70), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)))), const SizedBox(width: 8), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent), onPressed: () {}, child: const Padding(padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 10), child: Text('Comenzar')))]))
            ]),
          )
        ]),
      );

  Widget _poster({String? remote, String? asset}) => SizedBox(
        width: 110,
        child: Card(
          color: Colors.grey[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          clipBehavior: Clip.hardEdge,
          child: Stack(fit: StackFit.expand, children: [
            if (remote != null) Image.network(remote, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[800]))
            else if (asset != null) Image.asset(asset, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[800]))
            else Container(color: Colors.grey[800]),
            const Positioned(bottom: 6, left: 6, child: CircleAvatar(backgroundColor: Colors.black54, child: Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))
          ]),
        ),
      );

  Widget _reason(String title, String body, {String? asset}) => Card(
        color: Colors.deepPurple[800],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (asset != null) Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset(asset, fit: BoxFit.cover, width: double.infinity, errorBuilder: (c, e, s) => Container(color: Colors.grey[800])))),
            if (asset != null) const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(body, style: const TextStyle(color: Colors.white70, fontSize: 12))
          ]),
        ),
      );
}
