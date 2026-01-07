import 'package:flutter/material.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:audioplayers/audioplayers.dart';

// --- 全域播放器 ---
final player = AudioPlayer();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile Album',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Oswald', // 統一設定字體
      ),
      home: const SplashScreenPage(),
    );
  }
}

// ==========================================
//              資料模型 (Data Models)
// ==========================================
// 用來定義每一張專輯的資料，不用重複寫程式碼
class AlbumData {
  final String title;
  final String author;
  final String company;
  final String date;
  final String coverImage;
  final String introText;
  final String songPrefix; // mp3 檔名前綴 (例如 dreamS)
  final List<SongData> songs;

  AlbumData({
    required this.title,
    required this.author,
    required this.company,
    required this.date,
    required this.coverImage,
    required this.introText,
    required this.songPrefix,
    required this.songs,
  });
}

class SongData {
  final String name;
  final String time;
  final String image; // 歌曲的小圖示
  SongData(this.name, this.time, this.image);
}

// ==========================================
//              資料庫 (Database)
// ==========================================
// 這裡集中管理所有的專輯資料，方便修改
final List<AlbumData> allAlbums = [
  // 1. 夢想成真
  AlbumData(
    title: "夢想成真",
    author: "熊仔 Kumachan\n豹子膽 Bowz",
    company: "索尼音樂娛樂",
    date: "2018年5月3日",
    coverImage: "image/dreamAlbum.jpg",
    songPrefix: "dreamS",
    introText: "此張專輯內容講述一位憤世嫉俗的地下饒舌歌手Bowz，從無名到成名之後失去自我的過程。"
        "專輯名稱可以拆分為4種解讀方式，同時也是章節名稱，也代表著Bowz「夢想成真」的過程"
        "\n\nChap.1 夢．想．成真\n不得志地下饒舌歌手Bowz豹子膽，對主流音樂忿忿不平，夢想著改變流行音樂。"
        "\n\nChap.2 夢想．成．真\n豹子膽暴紅後，肆無忌憚享受成名快感，累積著業障。"
        "\n\nChap.3 夢．想成．真\n豹子膽的業果逐漸將他反噬，而夢境終於串成驚人的真相。"
        "\n\nFinal Chap. 夢．想．成．真",
    songs: [
      SongData("給愛麗絲 Für Elise", "4:49", "image/dream1.jpg"),
      SongData("禁愛令 Antilove", "4:55", "image/dream2.jpg"),
      SongData("走紅毯 Red Carpet", "3:23", "image/dream3.jpg"),
      SongData("假朋友真兄弟 FFRH", "4:39", "image/dream4.jpg"),
      SongData("大頭大頭 Big Head", "4:51", "image/dream5.jpg"),
      SongData("夢中夢 Dream within a Dream", "5:01", "image/dream6.jpg"),
      SongData("卡提諾 CK101", "4:12", "image/dream7.jpg"),
      SongData("失真 Derealization", "4:00", "image/dream8.jpg"),
      SongData("...夢中夢中... Endless Dreams", "3:48", "image/dream9.jpg"),
      SongData("夢∙想∙成∙真", "5:01", "image/dream10.jpg"),
    ],
  ),
  // 2. PRO
  AlbumData(
    title: "PRO",
    author: "熊仔 Kumachan",
    company: "索尼音樂娛樂",
    date: "2020年5月6日",
    coverImage: "image/proAlbum.jpg",
    songPrefix: "proS", // 假設你的檔名是 proS1.mp3
    introText: "若說第一張專輯《∞無限》是夢想的起點，帶著對未來的不確定性，彼時熊仔以一個「學霸Rapper」橫空出世..."
        "\n\n《PRO》專輯，將以熊仔最擅長的黑色幽默，直白地向大眾拋出疑問...",
    songs: [
      SongData("自信 Confidence", "4:25", "image/pro1.jpg"),
      SongData("星座學家 Dear Astrologist", "4:04", "image/pro2.jpg"),
      SongData("哪個胖子 What Fat Dude", "3:05", "image/pro3.jpg"),
      SongData("啞巴吃黃蓮 Censored Suffocation", "4:47", "image/pro4.jpg"),
      SongData("風頭上 Waveriders", "3:05", "image/pro5.jpg"),
      // ...你可以繼續補完剩下的歌
    ],
  ),
  // 3. Outta body
  AlbumData(
    title: "Outta body 靈魂出竅",
    author: "瘦子 E.SO",
    company: "滾石唱片",
    date: "2020年7月10日",
    coverImage: "image/outtabodyAlbum.jpg",
    songPrefix: "outS",
    introText: "全球暖化、森林大火、貧富不均、病毒蔓延...最好的辦法就是打開音樂，讓自己靈魂出竅一下！",
    songs: [
      SongData("Don't Worry About Me", "3:18", "image/out1.jpg"),
      SongData("Follow You", "6:33", "image/out2.jpg"),
      SongData("Hello Beautiful", "3:23", "image/out3.jpg"),
      SongData("CHANGE", "3:20", "image/out4.jpg"),
      // ...你可以繼續補完剩下的歌
    ],
  ),
  // 4. EARTHBOUND
  AlbumData(
    title: "EARTHBOUND",
    author: "瘦子 E.SO",
    company: "滾石唱片",
    date: "2022年2月16日",
    coverImage: "image/earthboundAlbum.jpg",
    songPrefix: "earthS",
    introText: "有沒有想過當有一天，人類不再居住在地球上...",
    songs: [
      SongData("Way Up", "4:40", "image/earth1.jpg"),
      SongData("祖先", "2:19", "image/earth2.jpg"),
      SongData("達文西 Da Vinci", "2:58", "image/earth3.jpg"),
      SongData("People", "3:41", "image/earth4.jpg"),
      // ...你可以繼續補完剩下的歌
    ],
  ),
];

// ==========================================
//              UI 頁面實作
// ==========================================

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(15, 15, 15, 1),
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: Stack(
              children: const [
                CustomAppBar(),
                Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: AlbumSelectionPage(),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          backgroundColor: const Color.fromRGBO(30, 30, 30, 1),
          title: const Text("Mobile Album",
              style: TextStyle(color: Colors.white, fontSize: 29)),
          leading: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Image.asset("image/LOGO.png", errorBuilder: (c,e,s)=>const Icon(Icons.album, color:Colors.white)),
          ),
        )
      ],
    );
  }
}

class AlbumSelectionPage extends StatelessWidget {
  const AlbumSelectionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 這裡我們用 GridView 或 Column 來排列專輯，比較靈活
    return SingleChildScrollView(
      child: Column(
        children: [
          // 第一排：夢想成真 & PRO
          Row(
            children: [
              _buildAlbumBtn(context, allAlbums[0]),
              _buildAlbumBtn(context, allAlbums[1]),
            ],
          ),
          // 第二排：Outta body & EARTHBOUND
          Row(
            children: [
              _buildAlbumBtn(context, allAlbums[2]),
              _buildAlbumBtn(context, allAlbums[3]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumBtn(BuildContext context, AlbumData album) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: 150,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 10,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              // 點擊專輯，跳轉到通用的專輯詳情頁
              Navigator.push(context, MaterialPageRoute(builder: (c) => AlbumDetailPage(album: album)));
            },
            child: Image.asset(album.coverImage, fit: BoxFit.cover,
                errorBuilder: (c,e,s)=>Container(color:Colors.grey, child: const Icon(Icons.broken_image))),
          ),
        ),
      ),
    );
  }
}

// --- 專輯詳情頁 (Overview) ---
class AlbumDetailPage extends StatelessWidget {
  final AlbumData album;
  const AlbumDetailPage({Key? key, required this.album}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(15, 15, 15, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(30, 30, 30, 1),
        title: const Text("Overview"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            // 專輯封面
            Center(child: Image.asset(album.coverImage, width: 300, height: 300)),
            const SizedBox(height: 20),
            // 專輯資訊
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 46),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "名稱 :  ${album.title}\n"
                      "原作 :  ${album.author}\n"
                      "唱片公司 :  ${album.company}\n"
                      "發行日期 :  ${album.date}",
                  style: const TextStyle(color: Colors.white, fontSize: 20, height: 1.8),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // 進入歌單按鈕
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(40, 40, 40, 1),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) => SongListPage(album: album)));
              },
              icon: const Icon(Icons.arrow_forward_rounded, color: Colors.white),
              label: const Text("Songs and Introduction",
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

// --- 歌曲列表與介紹頁 (Songs and Introduction) ---
class SongListPage extends StatefulWidget {
  final AlbumData album;
  const SongListPage({Key? key, required this.album}) : super(key: key);

  @override
  State<SongListPage> createState() => _SongListPageState();
}

class _SongListPageState extends State<SongListPage> {
  // 播放音樂
  Future<void> playMusic(int index) async {
    // 檔名規則：songPrefix + (index+1) + .mp3
    // 例如：dreamS1.mp3
    final fileName = "${widget.album.songPrefix}${index + 1}.mp3";
    try {
      await player.stop();
      // 假設你的 mp3 都在 image 資料夾下 (根據你之前的截圖)
      await player.play(AssetSource('image/$fileName'));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("正在播放: ${widget.album.songs[index].name}"), duration: const Duration(seconds: 1)),
      );
    } catch (e) {
      // 備用方案：試試看 assets 根目錄
      try {
        await player.play(AssetSource(fileName));
      } catch (e2) {
        print("播放失敗: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(15, 15, 15, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(30, 30, 30, 1),
        title: const Text("Introduction"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 介紹文字 ExpandableText
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: ExpandableText(
                widget.album.introText,
                style: const TextStyle(color: Colors.white, fontSize: 19, height: 1.8),
                expandText: '更多',
                collapseText: '收起',
                maxLines: 6,
                linkColor: Colors.blue,
              ),
            ),
            // Songs 標題條
            Container(
              height: 50,
              width: double.infinity,
              color: const Color.fromRGBO(30, 30, 30, 1),
              alignment: Alignment.centerLeft,
              child: const Text("   Songs",
                  style: TextStyle(color: Colors.white, fontSize: 29)),
            ),
            // 歌曲列表 (自動生成，不用寫10次)
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(), // 禁止內部捲動，交給外層
              shrinkWrap: true, // 根據內容高度縮放
              itemCount: widget.album.songs.length,
              separatorBuilder: (c, i) => Container(height: 3, color: const Color.fromRGBO(30, 30, 30, 1)),
              itemBuilder: (context, index) {
                final song = widget.album.songs[index];
                return InkWell(
                  onTap: () => playMusic(index), // 點擊整行都能播放
                  child: Row(
                    children: [
                      // 左側圖片按鈕
                      SizedBox(
                        height: 90,
                        width: 160,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset(song.image, fit: BoxFit.cover,
                              errorBuilder: (c,e,s)=>Container(color:Colors.grey)),
                        ),
                      ),
                      // 右側文字
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "${song.name}\n${song.time}",
                            style: const TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ),
                      // 播放圖示
                      const Padding(
                        padding: EdgeInsets.only(right: 20),
                        child: Icon(Icons.play_circle_fill, color: Colors.white54, size: 30),
                      )
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --- 啟動畫面 (Splash) ---
class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({Key? key}) : super(key: key);
  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  double logoOpacity = 1.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if(mounted) setState(() => logoOpacity = 0.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedOpacity(
          opacity: logoOpacity,
          duration: const Duration(milliseconds: 500),
          onEnd: () {
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (c) => const MyHomePage()));
          },
          child: SizedBox(
            width: 300,
            height: 300,
            child: Image.asset("image/logoandtext.png",
                errorBuilder: (c,e,s)=>const Text("Mobile Album", style:TextStyle(color:Colors.white, fontSize:30))),
          ),
        ),
      ),
    );
  }
}