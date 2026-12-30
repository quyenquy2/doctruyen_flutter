import '../../models/rating.dart';
import '../../models/account.dart';
import '../../models/story.dart';

/// Sample data used in demo mode (no Firebase needed).
class DemoData {
  const DemoData._();

  static final List<Account> accounts = [
    const Account(
      username: 'admin',
      password: 'admin123',
      email: 'admin@doctruyen.vn',
      role: 1,
    ),
    const Account(
      username: 'quyen',
      password: '123456',
      email: 'quyen@doctruyen.vn',
      role: 0,
    ),
    const Account(
      username: 'linh',
      password: '123456',
      email: 'linh@doctruyen.vn',
      role: 0,
    ),
  ];

  static final List<Story> stories = [
    Story(
      title: 'Doraemon và mùa đông',
      content:
          'Mùa đông đã đến rồi trời lạnh buốt, Doraemon không có gì để ăn cả. '
          'Doraemon mặc áo vào rồi ra ngoài kiếm thức ăn. Nó đi mãi đi mãi cuối cùng cũng tìm được hai củ cải trắng.\n\n'
          'Doraemon reo lên: "Ôi, ở đây có hai củ cải trắng liền, mình thật là may mắn!"\n\n'
          'Trên đường về, Doraemon gặp Nobita đang đói lả. Doraemon liền chia cho Nobita một củ cải. '
          'Tối hôm đó cả hai cùng ăn củ cải luộc, tuy đơn giản nhưng ấm áp vô cùng. '
          'Nobita thầm nghĩ: tình bạn đôi khi chỉ cần một củ cải nhỏ là đủ.',
      imageUrl: 'https://picsum.photos/seed/doraemon/400/600',
      favoriteCount: 12,
      createdAt: DateTime(2026, 12, 28).millisecondsSinceEpoch,
      category: 'Truyện tranh',
    ),
    Story(
      title: 'Sự tích cây vú sữa',
      content:
          'Ngày xưa, có một cậu bé ham chơi, một lần bị mẹ mắng, cậu bỏ nhà đi biền biệt. '
          'Người mẹ thương con, ngày ngày ra đầu ngõ ngóng chờ con về.\n\n'
          'Một hôm, người mẹ mệt lả ngồi dựa vào gốc cây trước nhà rồi hóa thành cây xanh. '
          'Khi cậu bé trở về, cây nghiêng cành, một quả rơi xuống tay cậu. '
          'Cậu cắn vào quả, dòng sữa trắng chảy ra thơm như sữa mẹ. Cậu òa khóc, gọi "mẹ ơi!" '
          'nhưng chỉ có lá cây xào xạc trong gió.',
      imageUrl: 'https://picsum.photos/seed/cotich1/400/600',
      favoriteCount: 8,
      createdAt: DateTime(2026, 12, 27).millisecondsSinceEpoch,
      category: 'Cổ tích',
    ),
    Story(
      title: 'Mắt biếc',
      content:
          'Ngạn yêu Hà Lan từ ngày còn thơ dại. Tình yêu của cậu giản dị như con đê làng, '
          'lặng lẽ như dòng sông quê chảy qua những mùa hoa gạo.\n\n'
          'Nhưng Hà Lan ra thành phố, rồi theo tiếng gọi của những giấc mơ xa xôi. '
          'Ngạn ở lại, viết những trang văn đầy nhớ nhung. Đôi mắt biếc của Hà Lan vẫn in sâu '
          'trong từng con chữ, như ánh trăng đêm rằm soi xuống mái trường cũ.',
      imageUrl: 'https://picsum.photos/seed/matbiec/400/600',
      favoriteCount: 25,
      createdAt: DateTime(2026, 12, 26).millisecondsSinceEpoch,
      category: 'Ngôn tình',
    ),
    Story(
      title: 'Thần điêu đại hiệp',
      content:
          'Dương Quá cô nhi bị mất cha mẹ từ nhỏ, được Cô Cô đưa về sống trong núi Chung Nam. '
          'Số phận đưa đẩy chàng gặp Tiểu Long Nữ trong nhà cổ mộ.\n\n'
          'Hai người cùng nhau tu luyện "Ngọc Nữ Tâm Kinh", tình cảm nảy nở lúc nào không hay. '
          'Trải qua bao sóng gió giang hồ, tình yêu của họ vẫn vẹn nguyên như ngày đầu, '
          'để lại trong lòng người đọc những dư âm khó quên về một mối tình vượt qua mọi định kiến.',
      imageUrl: 'https://picsum.photos/seed/kiemhiep1/400/600',
      favoriteCount: 18,
      createdAt: DateTime(2026, 12, 25).millisecondsSinceEpoch,
      category: 'Kiếm hiệp',
    ),
    Story(
      title: 'Ngôi nhà ma ám',
      content:
          'Gia đình Minh chuyển về căn nhà cổ ven đồi. Đêm đầu tiên, cả nhà nghe thấy tiếng gõ cửa '
          'dồn dập lúc nửa đêm, nhưng mở cửa ra thì không một bóng người.\n\n'
          'Minh tìm thấy trong tầng hầm một cuốn nhật ký ố vàng của chủ cũ. '
          'Cuốn nhật ký kể về một đứa trẻ bị bỏ quên trong căn phòng bí mật. '
          'Càng đọc, Minh càng rợn người: căn phòng đó... nằm ngay dưới chính phòng ngủ của cậu.',
      imageUrl: 'https://picsum.photos/seed/kinhdi1/400/600',
      favoriteCount: 15,
      createdAt: DateTime(2026, 12, 24).millisecondsSinceEpoch,
      category: 'Kinh dị',
    ),
    Story(
      title: 'Truyện cười dân gian: Ai ngu hơn ai',
      content:
          'Có hai người bạn đi câu cá. Một người gọi điện về nhà nói với vợ: "Mai tôi về, đừng nấu cơm!" '
          'Vợ anh ta hỏi: "Sao vậy?" Anh ta đáp: "Vì tôi sắp câu được con cá to rồi!"\n\n'
          'Người kia thấy thế cũng gọi về: "Mai tôi về luôn!" Vợ anh ta sốt ruột hỏi: "Anh câu được cá à?" '
          'Anh ta gãi đầu: "Không, tôi quên mang cần câu rồi!"',
      imageUrl: 'https://picsum.photos/seed/truyencuoi1/400/600',
      favoriteCount: 6,
      createdAt: DateTime(2026, 12, 23).millisecondsSinceEpoch,
      category: 'Truyện cười',
    ),
    Story(
      title: 'Tiểu thuyết: Đồi gió hú',
      content:
          'Trên đồi hoang Yorkshire, biệt thự Wuthering Heights đứng trơ trọi giữa gió. '
          'Heathcliff - một đứa trẻ bị bỏ rơi - lớn lên cùng Catherine, tình yêu của chàng '
          'cũng mãnh liệt như cơn gió nơi đây.\n\n'
          'Nhưng định kiến xã hội đã chia cắt họ. Catherine lấy người khác, còn Heathcliff '
          'trở về với lòng hận thù và một trái tim tan vỡ. Câu chuyện tình yêu và trả thù '
          'này đã làm rung động hàng triệu trái tim qua nhiều thế hệ.',
      imageUrl: 'https://picsum.photos/seed/tieuthuyet1/400/600',
      favoriteCount: 10,
      createdAt: DateTime(2026, 12, 22).millisecondsSinceEpoch,
      category: 'Tiểu thuyết',
    ),
    Story(
      title: 'Rùa và thỏ',
      content:
          'Thỏ kiêu ngạo thách rùa chạy đua. Vừa phất cờ, thỏ đã phóng vút đi, bỏ xa rùa '
          'hàng trăm mét.\n\n'
          'Giữa đường, thỏ thấy bãi cỏ non mơn mởn liền dừng lại gặm cỏ rồi ngủ một giấc dài. '
          'Còn rùa, tuy chậm chạp nhưng kiên trì bước đều, không ngừng nghỉ. '
          'Khi thỏ tỉnh giấc, rùa đã chạm đích. Thỏ cúi đầu: "Mình thua rồi, sự kiên trì '
          'còn hơn tài năng mà kiêu ngạo."',
      imageUrl: 'https://picsum.photos/seed/ruatho/400/600',
      favoriteCount: 4,
      createdAt: DateTime(2026, 12, 21).millisecondsSinceEpoch,
      category: 'Cổ tích',
    ),
    Story(
      title: 'Kiếm hiệp: Ỷ Thiên Đồ Long ký',
      content:
          'Trương Vô Kỵ mang trong mình huyết thù cả nhà bị hãm hại, lưu lạc giang hồ. '
          'Nhờ kỳ ngộ học được Cửu Dương Thần Công, chàng trở thành minh chủ võ lâm.\n\n'
          'Giữa chính tà hai phái, chàng phải lựa chọn giữa tình yêu với Triệu Mẫn '
          'và trách nhiệm với võ lâm. Câu chuyện đầy những màn đấu võ nghẹt thở '
          'và những mối tình éo le đã đi vào lòng người hâm mộ kiếm hiệp.',
      imageUrl: 'https://picsum.photos/seed/kiemhiep2/400/600',
      favoriteCount: 21,
      createdAt: DateTime(2026, 12, 20).millisecondsSinceEpoch,
      category: 'Kiếm hiệp',
    ),
    Story(
      title: 'Ngôn tình: Yêu em từ cái nhìn đầu tiên',
      content:
          'Cô nàng designer trẻ tuổi Mỹ Lâm vô tình gặp chàng tổng giám đốc lạnh lùng Hoàng Phong '
          'trong một buổi triển lãm tranh.\n\n'
          'Chỉ một ánh nhìn thoáng qua, định mệnh đã se duyên. Nhưng con đường đến với nhau '
          'chẳng hề bằng phẳng: sự nghi ngờ, hiểu lầm và cả một bí mật gia đình chôn giấu bao năm. '
          'Liệu tình yêu có đủ mạnh để vượt qua tất cả?',
      imageUrl: 'https://picsum.photos/seed/ngontinh1/400/600',
      favoriteCount: 30,
      createdAt: DateTime(2026, 12, 19).millisecondsSinceEpoch,
      category: 'Ngôn tình',
    ),
  ];

  static final List<Rating> ratings = [
    Rating(
      id: 'dg1',
      content: 'Truyện rất ý nghĩa, đọc xong thấy ấm lòng!',
      username: 'quyen',
      storyTitle: 'Doraemon và mùa đông',
    ),
    Rating(
      id: 'dg2',
      content: 'Nội dung hay nhưng hơi buồn.',
      username: 'linh',
      storyTitle: 'Mắt biếc',
    ),
    Rating(
      id: 'dg3',
      content: 'Hồi hộp từ đầu đến cuối, rất đáng đọc!',
      username: 'quyen',
      storyTitle: 'Ngôi nhà ma ám',
    ),
  ];
}
