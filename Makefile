# Makefile

# Генерация кода (например, freezed, json_serializable и т.п.)
gen:
	flutter pub run build_runner build --delete-conflicting-outputs

# Получение зависимостей
get:
	flutter pub get

# Очистка проекта
clean:
	flutter clean


# ===== Локализация (intl_utils) =====
# Генерация локализации
l10n:
	flutter pub run intl_utils:generate

# Очистка и генерация локализации заново
l10n-clean:
	rm -rf lib/generated/l10n.dart
	make l10n



