## Tutorial 3

1. Mengimplementasikan anim walk menggunakan AnimationPlayer dengan waktu 1 detik looping, diawali state idle yang hanya beberapa fps pertama, dilanjutkan dengan 2 state berjalan yang dibagi menjadi 2 sisanya.
2. Mengimplementasikan crouch dengan merubah lokasi rect dan juga ukuran collision agar sesuai dengan tinggi rect yang berbeda.
3. Mengimplementasikan juga arah hadap character sesuai dengan arah jalannya yang terakhir (atau saat berjalan).

## Tutorial 5

1. Mengganti objek player yang awalnya player menjadi player2 dengan perubahan mengikuti tutorial yang ada.
2. Membuat objek baru yaitu zombie yang memiliki anim idle, walk, dan dying. zombie ini akan berjalan looping kanan ke kiri dengan setiap perubahan arah diinisiasi dengan is_on_wall. Lalu memilik 2 Area2D yang ada pada bagian atas, dan bagian sisinya dimana ketika player menyentuh bagian atas, maka akan ada inisiasi anim dying di zombie dan menghilangkan keseluruhan collision, Area2D, hingga mekanisme berjalannya. Jika player menyentuh sisinya, maka player akan balik ke spawn awal.
3. Implementasi audio effects untuk zombie, mulai dari audio effect saat idle/walk dan juga audio effect saat dying. sumber asset audio diambil dari [ZombieDeath.wav by JollyGreenZ](https://freesound.org/s/534602/), and [Zombie_4 by ohheyvoid](https://freesound.org/s/540822/).
4. Untuk musik latar belakang, saya mengambil asset dari [Sad Dramatic background music by Destructo20](https://freesound.org/s/818992/) dan dimasukkan ke dalam Main Screen.
5. Audio Feedback saya ambil dari ZombieDeath sebelumnya, dan diinisiasi ketika zombie saat dying dengan execute anim dying dan execute sound ZombieDeath.
6. Musik latar belakang saat ini akan bertambah volume semakin dekat dengan finish semakin tinggi volumenya.
7. Ide tersebut diambil dari referensi berikut: [Youtube](https://youtu.be/poKey1B8KFc), dan [StackOverflow](https://stackoverflow.com/questions/68851722/several-collisionshape2d-for-a-animatedspriteframe).
8. Implementasi Player Crawl/Merangkak dan juga Climb/Memanjat.
9. Menambah Asset [kenney new-platformer-pack](https://kenney.nl/assets/new-platformer-pack) kedalam folder.