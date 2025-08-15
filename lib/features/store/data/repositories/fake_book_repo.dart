class FakeBookRepository {
  List<Map<String, String>> getBestSellers() => [
    {
      'title': 'Sefiller',
      'author': 'Victor Hugo',
      'price': '250',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Les_Mis%C3%A9rables_%28Victor_Hugo%29%2C_1862.jpg/640px-Les_Mis%C3%A9rables_%28Victor_Hugo%29%2C_1862.jpg',
    },
    {
      'title': 'Suç ve Ceza',
      'author': 'Fyodor Dostoyevski',
      'price': '170',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/4/4b/Crimeandpunishmentcover.png',
    },
    {
      'title': 'Yüzyıllık Yalnızlık',
      'author': 'Gabriel García Márquez',
      'price': '300',
      'image':
          'https://upload.wikimedia.org/wikipedia/en/0/04/Cien_a%C3%B1os_de_soledad_%281967%29.jpg',
    },
    {
      'title': 'Kürk Mantolu Madonna',
      'author': 'Sabahattin Ali',
      'price': '90',
      'image':
          'https://upload.wikimedia.org/wikipedia/tr/8/84/K%C3%BCrk_Mantolu_Madonna.jpg',
    },
    {
      'title': '1984',
      'author': 'George Orwell',
      'price': '90',
      'image': 'https://upload.wikimedia.org/wikipedia/en/c/c3/1984first.jpg',
    },
  ];

  List<Map<String, String>> getNewArrivals() => [
    {
      'title': 'Sonbahar',
      'author': 'Albert Camus',
      'price': '200',
      'image':
          'https://upload.wikimedia.org/wikipedia/en/3/3b/La_Peste_Albert_Camus.jpg',
    },
    {
      'title': 'Anna Karenina',
      'author': 'Lev Tolstoy',
      'price': '220',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/1/11/AnnaKareninaTitlePage.jpg',
    },
    {
      'title': 'Bülbülü Öldürmek',
      'author': 'Harper Lee',
      'price': '180',
      'image':
          'https://upload.wikimedia.org/wikipedia/en/7/79/To_Kill_a_Mockingbird.JPG',
    },
    {
      'title': 'Don Quijote',
      'author': 'Miguel de Cervantes',
      'price': '300',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/6/6f/Don_Quixote_First_Edition_Title_Page.jpg',
    },
    {
      'title': 'Jane Eyre',
      'author': 'Charlotte Brontë',
      'price': '150',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/3/34/Jane_Eyre_title_page.jpg',
    },
  ];

  List<Map<String, String>> getRecommendedBooks() => [
    {
      'title': 'Moby Dick',
      'author': 'Herman Melville',
      'price': '210',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/4/41/Moby-Dick_FE_title_page.jpg',
    },
    {
      'title': 'The Great Gatsby',
      'author': 'F. Scott Fitzgerald',
      'price': '190',
      'image':
          'https://upload.wikimedia.org/wikipedia/en/f/f7/TheGreatGatsby_1925jacket.jpeg',
    },
    {
      'title': 'Pride and Prejudice',
      'author': 'Jane Austen',
      'price': '200',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/PrideAndPrejudiceTitlePage.jpg/640px-PrideAndPrejudiceTitlePage.jpg',
    },
    {
      'title': 'Dracula',
      'author': 'Bram Stoker',
      'price': '180',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/5/5c/Dracula_1897_first_edition_title_page.jpg',
    },
    {
      'title': 'Frankenstein',
      'author': 'Mary Shelley',
      'price': '160',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/1/1c/Frankenstein_1818_edition_title_page.jpg',
    },
  ];
}
