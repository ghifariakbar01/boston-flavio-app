## The Why

untuk mensimplifikasi codebase, clean architecture folder structure yang digunakan
di /data/ adalah
 - produkRemoteDataSource.dart
 - produk.dart
 - produkRepository.dart

 dengan Abstrak Repository di /domain saja tanpa /entities dan /usecases, sedangkan di presentation
 - providers/
 - screens/
 - widgets/

 tetap digunakan, dengan struktur folder ini development untuk app Boston Flavio dianggap lebih mudah dimaintain, namun folder clean architecture BloC tetap menjadi acuan