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
		The current Lime API exposes System.getPreferredLocales().
	**/
	public static var currentLocale(get, never):Locale;

	public function new() {}

	private function get_region():String
	{
		return country;
	}

	private static function get_currentLocale():Locale
	{
		var locales = System.getPreferredLocales();

		if (locales != null && locales.length > 0)
		{
			return locales[0];
		}

		return new Locale();
	}
}
