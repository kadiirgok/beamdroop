# Assets/Images

Bu klasöre uygulama için görselleri ekleyebilirsiniz.

## Logo Ekleme

Logonuzu bu klasöre koyun:
- `logo.png` (tercih edilen)
- `logo.svg` (vektörel)
- `icon.png` (app icon için)

## Kullanım

Logo'yu Flutter kodunda kullanmak için:

```dart
Image.asset('assets/images/logo.png')
```

veya

```dart
Image.asset(
  'assets/images/logo.png',
  width: 200,
  height: 200,
)
```

## Dosya Formatları

Desteklenen formatlar:
- PNG (şeffaf arka plan için)
- JPG/JPEG
- SVG (flutter_svg paketi ile)
- WebP

## Öneriler

- Logo için PNG kullanın (şeffaf arka plan)
- Farklı çözünürlükler için 1x, 2x, 3x versiyonları ekleyin
- Dosya boyutunu küçük tutun (optimize edin)
