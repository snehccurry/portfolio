# Abhay Gaur — portfolio (Flutter)

The Flutter version of Abhay Gaur's portfolio: desktop, mobile and web software, designed and built by the founder of Longai Industries.

The React version lives in its own repository: [snehccurry/portfolio-website](https://github.com/snehccurry/portfolio-website).

## Web build

A ready-to-serve web build is committed in `build/web`. To host it, point the static host at `build/web` (no build step needed). To preview locally:

```
python -m http.server 8080 --directory build/web
```

## Develop

```
flutter pub get
flutter run -d chrome
```

After changing anything in `lib/` or `assets/`, rebuild the web output and commit it:

```
flutter build web --release
```
