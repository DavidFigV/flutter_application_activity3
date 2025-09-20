### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\pubspec.yaml
*Saved at: 19/9/2025, 23:47:45*

**[REMOVED]**
```
(from line ~33)

  # The following adds the Cupertino Icons font to your application.
  # Use with the CupertinoIcons class for iOS style icons.

```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:38:27*

**[REMOVED]**
```
(from line ~48)
  children: [
    ElevatedButton(
      onPressed: () => _guardarCitaDemo(context),
      child: const Text('Guardar cita demo'),
    ),
    const SizedBox(height: 20),
    Expanded(
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('citas_prueba').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No hay citas guardadas.'));
          }

```
**[ADDED]**
```
48            children: [
49              ElevatedButton(
50                onPressed: () => _guardarCitaDemo(context),
51                child: const Text('Guardar cita demo'),
52              ),
53              const SizedBox(height: 20),
54              Expanded(
55                child: StreamBuilder<QuerySnapshot>(
56                  stream: FirebaseFirestore.instance.collection('citas_prueba').snapshots(),
57                  builder: (context, snapshot) {
58                    if (snapshot.hasError) {
59                      return Center(child: Text('Error: ${snapshot.error}'));
60                    }
61                    if (snapshot.connectionState == ConnectionState.waiting) {
62                      return const Center(child: CircularProgressIndicator());
63                    }
64                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
65                      return const Center(child: Text('No hay citas guardadas.'));
66                    }
```
**[REMOVED]**
```
(from line ~68)
          final citas = snapshot.data!.docs;

```
**[ADDED]**
```
68                    final citas = snapshot.data!.docs;
```
**[REMOVED]**
```
(from line ~70)
          return ListView.builder(
            itemCount: citas.length,
            itemBuilder: (context, index) {
              final cita = citas[index].data() as Map<String, dynamic>;
              return ListTile(
                title: Text('Paciente: ${cita['paciente']}'),
                subtitle: Text('Síntoma: ${cita['sintoma']}'),
                trailing: Text('Fecha: ${cita['fecha']}'),
              );
            },
          );
        },

```
**[ADDED]**
```
70                    return ListView.builder(
71                      itemCount: citas.length,
72                      itemBuilder: (context, index) {
73                        final cita = citas[index].data() as Map<String, dynamic>;
74                        return ListTile(
75                          title: Text('Paciente: ${cita['paciente']}'),
76                          subtitle: Text('Síntoma: ${cita['sintoma']}'),
77                          trailing: Text('Fecha: ${cita['fecha']}'),
78                        );
79                      },
80                    );
81                  },
82                ),
83              ),
84            ],
```
**[REMOVED]**
```
(from line ~86)
    ),
  ],
),

```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:38:19*

**[REMOVED]**
```
(from line ~47)
      body: Center(
        child: ElevatedButton(
          onPressed: () => _guardarCitaDemo(context),
          child: const Text('Guardar cita demo'),
        ),

```
**[ADDED]**
```
47          body: Column(
48      children: [
49        ElevatedButton(
50          onPressed: () => _guardarCitaDemo(context),
51          child: const Text('Guardar cita demo'),
52        ),
53        const SizedBox(height: 20),
54        Expanded(
55          child: StreamBuilder<QuerySnapshot>(
56            stream: FirebaseFirestore.instance.collection('citas_prueba').snapshots(),
57            builder: (context, snapshot) {
58              if (snapshot.hasError) {
59                return Center(child: Text('Error: ${snapshot.error}'));
60              }
61              if (snapshot.connectionState == ConnectionState.waiting) {
62                return const Center(child: CircularProgressIndicator());
63              }
64              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
65                return const Center(child: Text('No hay citas guardadas.'));
66              }
67    
68              final citas = snapshot.data!.docs;
69    
70              return ListView.builder(
71                itemCount: citas.length,
72                itemBuilder: (context, index) {
73                  final cita = citas[index].data() as Map<String, dynamic>;
74                  return ListTile(
75                    title: Text('Paciente: ${cita['paciente']}'),
76                    subtitle: Text('Síntoma: ${cita['sintoma']}'),
77                    trailing: Text('Fecha: ${cita['fecha']}'),
78                  );
79                },
80              );
81            },
```
**[ADDED]**
```
83        ),
84      ],
85    ),
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:37:21*

**[REMOVED]**
```
(from line ~31)
    await FirebaseFirestore.instance.collection('cita_prueba').add({

```
**[ADDED]**
```
31        await FirebaseFirestore.instance.collection('citas_prueba').add({
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:37:14*

**[REMOVED]**
```
(from line ~31)
    await FirebaseFirestore.instance.collection('DocApp').add({

```
**[ADDED]**
```
31        await FirebaseFirestore.instance.collection('cita_prueba').add({
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:37:05*

**[REMOVED]**
```
(from line ~33)
      'motivo': 'Dolor de cabeza',

```
**[ADDED]**
```
33          'sintoma': 'Dolor de cabeza',
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:37:00*

**[REMOVED]**
```
(from line ~35)
      

```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:36:58*

**[REMOVED]**
```
(from line ~35)
      'creadoEn': FieldValue.serverTimestamp(),

```
**[ADDED]**
```
35          
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\lib\main.dart
*Saved at: 19/9/2025, 23:36:54*

**[REMOVED]**
```
(from line ~33)
      'motivo': 'Revisión general',

```
**[ADDED]**
```
33          'motivo': 'Dolor de cabeza',
```

---

### 📄 d:\Programing_Code\M2_Frontend_Proyects\activity_3\flutter_application_activity3\android\settings.gradle.kts
*Saved at: 19/9/2025, 23:26:12*

**[ADDED]**
```
14            gradlePluginPortal()
```
**[REMOVED]**
```
(from line ~17)
        gradlePluginPortal()

```

---

### 📄 c:\Users\tutro\AppData\Roaming\Code\User\settings.json
*Saved at: 19/9/2025, 23:15:41*

**[REMOVED]**
```
(from line ~42)
    "dart.sdkPath": null

```
**[ADDED]**
```
42        "dart.sdkPath": null,
43        "java.jdt.ls.java.home": ""
```

---

