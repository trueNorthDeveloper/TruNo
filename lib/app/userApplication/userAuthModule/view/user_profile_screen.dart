import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userAuthModule/model/user_profile_model.dart';

import 'package:truenorthflutterfrontend/service/token/tokenService.dart';

// class UserProfileUI extends StatefulWidget {
//   const UserProfileUI({super.key});

//   @override
//   State<UserProfileUI> createState() => _MyUserProfile();
// }

// class _MyUserProfile extends State<UserProfileUI> {
//   late Future<UserProfileModel?> futureAlbum;
//   @override
//   void initState() {
//     super.initState();
//     futureAlbum = userProfile();
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   Future<UserProfileModel?> userProfile() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//     //  print(prefs.getString("userProfile"));

//       final cachedProfile = prefs.getString("userProfile");
//       if (cachedProfile != null && cachedProfile.isNotEmpty) {
//         try {
//           final parsed = jsonDecode(cachedProfile);
//           return UserProfileModel.fromJson(parsed);
//         } catch (e) {
//           print("Failed to parse cached profile: $e");
//         }
//       }
//       final auth = TokenService();
//       final response = await auth.authorizedGet("profile");

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         try {
//           final json = jsonDecode(response.body);
//           final userProfile = UserProfileModel.fromJson(json);

//           await prefs.setString("userProfile", response.body);

//           return userProfile;
//         } catch (e) {
//           // print("Error parsing JSON response: $e");
//           return null;
//         }
//       } else {
//         print("Failed to fetch profile. Status code: ${response.statusCode}");
//         return null;
//       }
//     } on http.ClientException catch (e) {
//       print("HTTP error: $e");
//       return null;
//     } on PlatformException catch (e) {
//       print("Platform exception: $e");
//       return null;
//     } catch (e) {
//       print("Unexpected error: $e");
//       return null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConFig.init(context);
//     return PopScope(
//         canPop: false,
//         onPopInvokedWithResult: (didPop, result) async {
//           if (didPop) return;
//           final shouldExit = await showDialog<bool>(
//               context: context,
//               builder: (context) => AlertDialog(
//                     title: const Text('Exit App'),
//                     content: const Text('Are you sure you want to exit?'),
//                     actions: [
//                       TextButton(
//                         onPressed: () => Navigator.pop(context, false),
//                         child: const Text('No'),
//                       ),
//                       TextButton(
//                         onPressed: () => Navigator.pop(context, true),
//                         child: const Text('Yes'),
//                       ),
//                     ],
//                   ));
//           if (shouldExit == true) {
//             SystemNavigator.pop(); // Recommended way to exit
//           }
//         },
//         child: Scaffold(
//             body: SafeArea(
//                 child: SizedBox(
//                     height: SizeConFig.screenHeight,
//                     width: SizeConFig.screenWidth,
//                     child: Column(children: [
//                       SizedBox(height: SizeConFig.screenHeight * 2 / 100),
//                       SizedBox(
//                           width: SizeConFig.screenWidth * 95 / 100,
//                           child: Column(children: [
//                             FutureBuilder(
//                               future: futureAlbum,
//                               builder: (context, snapshot) {
//                                 if (snapshot.hasData) {
//                                   return Column(
//                                     children: [
//                                       Container(
//                                         padding: EdgeInsets.all(3),
//                                         decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           border: Border.all(
//                                               color: const Color.fromARGB(
//                                                   169, 106, 122, 44),
//                                               width: 2),
//                                         ),
//                                         child: ClipOval(
//                                           child: snapshot
//                                                   .data!.imageURL.isNotEmpty
//                                               ? Image.network(
//                                                   snapshot.data!.imageURL,
//                                                   height:
//                                                       SizeConFig.screenHeight *
//                                                           0.1,
//                                                   width:
//                                                       SizeConFig.screenWidth *
//                                                           0.2,
//                                                   fit: BoxFit.cover,
//                                                   loadingBuilder: (context,
//                                                       child, loadingProgress) {
//                                                     if (loadingProgress == null)
//                                                       return child;
//                                                     return const Center(
//                                                         child:
//                                                             CircularProgressIndicator());
//                                                   },
//                                                   errorBuilder: (context, error,
//                                                       stackTrace) {
//                                                     return Image.asset(
//                                                       Appimage.splash,
//                                                       height: SizeConFig
//                                                               .screenHeight *
//                                                           0.1,
//                                                       width: SizeConFig
//                                                               .screenWidth *
//                                                           0.2,
//                                                       fit: BoxFit.cover,
//                                                     );
//                                                   },
//                                                 )
//                                               : Image.asset(
//                                                   Appimage.splash,
//                                                   height:
//                                                       SizeConFig.screenHeight *
//                                                           0.1,
//                                                   width:
//                                                       SizeConFig.screenWidth *
//                                                           0.2,
//                                                   fit: BoxFit.cover,
//                                                 ),
//                                         ),
//                                       ),
//                                       SizedBox(
//                                           height: SizeConFig.screenHeight *
//                                               0.5 /
//                                               100),
//                                       Column(
//                                         children: [
//                                           customUIandText(
//                                               "Name", snapshot.data!.empName),
//                                           customUIandText(
//                                               "Empid", snapshot.data!.empId),
//                                           customUIandText(
//                                               "Email", snapshot.data!.empEmail),
//                                           customUIandText("Phone Number",
//                                               snapshot.data!.empPhone),
//                                           // customUIandText("Designation",
//                                           //     snapshot.data!.empDesignation),
//                                           customUIandText(
//                                               "Role", snapshot.data!.empRole),
//                                         ],
//                                       ),
//                                     ],
//                                   );
//                                 }
//                                 if (snapshot.hasError) {
//                                   return Text('${snapshot.error}');
//                                 }

//                                 return CircularProgressIndicator();
//                               },
//                             )
//                           ]))
//                     ])))));
//   }

//   Widget customUIandText(String uiName, String uiData) {
//     return Container(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "$uiName",
//             style: TextStyle(
//                 color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w600),
//           ),
//           SizedBox(height: SizeConFig.screenHeight * 0.5 / 100),
//           Text(
//             "$uiData",
//             style: TextStyle(
//                 color: Colors.black, fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//           SizedBox(height: SizeConFig.screenHeight * 0.5 / 100),
//           Container(
//             height: 0.5,
//             decoration: BoxDecoration(color: Colors.black),
//           ),
//           SizedBox(height: SizeConFig.screenHeight * 0.5 / 100),
//         ],
//       ),
//     );
//   }
// }
class UserProfileUI extends StatefulWidget {
  const UserProfileUI({super.key});

  @override
  State<UserProfileUI> createState() => _UserProfileUIState();
}

class _UserProfileUIState extends State<UserProfileUI> {
  static const _cacheKey = "userProfile";

  UserProfileModel? _profile;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ------------------------------------------------------------------
  // DATA
  // Show the cached profile instantly, then refresh from the server so
  // the data never stays stale.
  // ------------------------------------------------------------------
  // Future<void> _load() async {
  //   if (_profile == null) {
  //     final cached = await _readCache();
  //     if (!mounted) return;
  //     if (cached != null) {
  //       setState(() {
  //         _profile = cached;
  //         _loading = false;
  //       });
  //     }
  //   }

  //   final fresh = await _fetchFromServer();
  //   if (!mounted) return;

  //   setState(() {
  //     if (fresh != null) {
  //       _profile = fresh;
  //       _error = null;
  //     } else if (_profile == null) {
  //       _error = "Could not load your profile.\nCheck your connection and try again.";
  //     }
  //     _loading = false;
  //   });
  // }
Future<void> _load({bool forceRefresh = false}) async {
  // 1) Use the saved profile if it exists, and stop there
  if (!forceRefresh) {
    final cached = await _readCache();
    if (!mounted) return;
    if (cached != null) {
      setState(() {
        _profile = cached;
        _loading = false;
        _error = null;
      });
      return; // no API call
    }
  }

  // 2) Nothing saved (or manual refresh): call the API and save the result
  final fresh = await _fetchFromServer();
  if (!mounted) return;

  setState(() {
    if (fresh != null) {
      _profile = fresh;
      _error = null;
    } else if (_profile == null) {
      _error =
          "Could not load your profile.\nCheck your connection and try again.";
    }
    _loading = false;
  });
}

  Future<UserProfileModel?> _readCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw == null || raw.isEmpty) return null;
      return UserProfileModel.fromJson(jsonDecode(raw));
    } catch (e) {
      debugPrint("Failed to parse cached profile: $e");
      return null;
    }
  }

  Future<UserProfileModel?> _fetchFromServer() async {
    try {
      final response = await TokenService()
          .authorizedGet("profile")
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final profile = UserProfileModel.fromJson(jsonDecode(response.body));
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_cacheKey, response.body);
        return profile;
      }
      debugPrint("Profile request failed: ${response.statusCode}");
      return null;
    } on TimeoutException {
      debugPrint("Profile request timed out");
      return null;
    } on http.ClientException catch (e) {
      debugPrint("HTTP error: $e");
      return null;
    } on PlatformException catch (e) {
      debugPrint("Platform exception: $e");
      return null;
    } catch (e) {
      debugPrint("Unexpected error: $e");
      return null;
    }
  }

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    await _load();
  }

  // ------------------------------------------------------------------
  // HELPERS
  // ------------------------------------------------------------------
  String _val(String? v) => (v == null || v.trim().isEmpty) ? '-' : v.trim();

  String _initials(String name) {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Future<void> _copy(String label, String value) async {
    if (value == '-') return;
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text("$label copied"),
        duration: const Duration(seconds: 1),
      ));
  }

  Future<void> _confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit App'),
        content: const Text('Are you sure you want to exit?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );
    if (shouldExit == true) SystemNavigator.pop();
  }

  // ------------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _confirmExit();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        body: _body(),
      ),
    );
  }

  Widget _body() {
    if (_loading && _profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_profile == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text(_error ?? "Profile not available.",
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _retry,
                icon: const Icon(Icons.refresh),
                label: const Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }

    final p = _profile!;

    return RefreshIndicator(
        onRefresh: () => _load(forceRefresh: true),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        children: [
          _header(p),
          Padding(
            padding: const EdgeInsets.all(16),
            child: _infoCard(p),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text("Pull down to refresh",
                style: TextStyle(fontSize: 11, color: Colors.grey)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ------------------------------------------------------------------
  // HEADER
  // ------------------------------------------------------------------
  Widget _header(UserProfileModel p) {
    final scheme = Theme.of(context).colorScheme;
    final name = _val(p.empName);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
          16, MediaQuery.of(context).padding.top + 28, 16, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, scheme.primary.withOpacity(0.7)],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
                color: Colors.white, shape: BoxShape.circle),
            child: ClipOval(child: _avatar(p, name)),
          ),
          const SizedBox(height: 14),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (_val(p.empRole) != '-')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _val(p.empRole),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
              ),
            ),
        ],
      ),
    );
  }

  Widget _avatar(UserProfileModel p, String name) {
    const double size = 96;

    Widget initials() => Container(
          width: size,
          height: size,
          color: Colors.indigo.shade100,
          alignment: Alignment.center,
          child: Text(
            _initials(name),
            style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.indigo.shade700),
          ),
        );

    if (p.imageURL.isEmpty) return initials();

    return Image.network(
      p.imageURL,
      width: size,
      height: size,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          width: size,
          height: size,
          child: const Center(
              child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2))),
        );
      },
      errorBuilder: (_, __, ___) => initials(),
    );
  }

  // ------------------------------------------------------------------
  // INFO CARD
  // ------------------------------------------------------------------
  Widget _infoCard(UserProfileModel p) {
    final rows = <Widget>[
      _infoTile(Icons.badge_outlined, "Employee ID", _val(p.empId)),
      _infoTile(Icons.email_outlined, "Email", _val(p.empEmail)),
      _infoTile(Icons.phone_outlined, "Phone number", _val(p.empPhone)),
      _infoTile(Icons.work_outline, "Role", _val(p.empRole), copyable: false),
      // _infoTile(Icons.apartment, "Designation", _val(p.empDesignation)),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i != rows.length - 1)
              Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          ],
        ],
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value,
      {bool copyable = true}) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onLongPress: copyable ? () => _copy(label, value) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: Colors.indigo),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 3),
                  Text(value,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            if (copyable && value != '-')
              const Icon(Icons.copy, size: 16, color: Colors.black26),
          ],
        ),
      ),
    );
  }
}