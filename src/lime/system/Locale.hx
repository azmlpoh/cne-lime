package lime.system;

class Locale
{
	public var language:String;
	public var country:String;

	/**
		Backwards-compatible region getter used by OpenFL.
	**/
	public var region(get, never):String;

	/**
		Backwards-compatible current locale used by OpenFL.
		This uses the platform locale directly so it does not depend on the
		newer System.getPreferredLocales native function.
	**/
	public static var currentLocale(get, never):Locale;

	private static var __currentLocale:Locale;

	public function new() {}

	private function get_region():String
	{
		return country;
	}

	private static function get_currentLocale():Locale
	{
		if (__currentLocale == null)
		{
			var value:String = null;

			#if (js && html5)
			value = untyped navigator.language;
			#elseif android
			var getDefault:Void->Dynamic = JNI.createStaticMethod("java/util/Locale", "getDefault", "()Ljava/util/Locale;");
			var toString:Dynamic->String = JNI.createMemberMethod("java/util/Locale", "toString", "()Ljava/lang/String;");
			value = toString(getDefault());
			#elseif (lime_cffi && !macro)
			value = CFFI.load("lime", "lime_locale_get_system_locale", 0)();
			#end

			if (value == null || value == "")
			{
				value = "en-US";
			}

			var locale = new Locale();
			var separator = value.indexOf("_");

			if (separator == -1)
			{
				separator = value.indexOf("-");
			}

			if (separator == -1)
			{
				locale.language = value;
			}
			else
			{
				locale.language = value.substring(0, separator);
				locale.country = value.substring(separator + 1);
			}

			__currentLocale = locale;
		}

		return __currentLocale;
	}
}
