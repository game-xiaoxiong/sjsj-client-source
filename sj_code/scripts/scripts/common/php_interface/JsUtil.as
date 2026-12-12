package common.php_interface
{
   import flash.external.ExternalInterface;
   
   public class JsUtil
   {
      
      private static const GET_TOP_URL:String = "document.insertScript = function ()" + "{" + "\treturn window.location.href" + "}";
      
      public function JsUtil()
      {
         super();
      }
      
      public static function showPayView() : void
      {
         PayJs.ShowPayView();
      }
      
      public static function getUrlParamsObject(param1:String = "") : Object
      {
         var array:Array = null;
         var i:int = 0;
         var str:String = null;
         var childArray:Array = null;
         var key:String = null;
         var value:String = null;
         var nowUrl:String = param1;
         var map:Object = new Object();
         if(nowUrl == "" && !ExternalInterface.available)
         {
            return map;
         }
         try
         {
            if(nowUrl == "")
            {
               nowUrl = ExternalInterface.call("window.location.search.substring",1);
            }
            map["url"] = nowUrl;
            array = nowUrl.split("&");
            i = 0;
            while(i < array.length)
            {
               str = array[i];
               childArray = str.split("=");
               if(childArray.length == 2)
               {
                  key = childArray[0];
                  value = childArray[1];
                  map[key] = value;
               }
               i++;
            }
         }
         catch(error:Error)
         {
         }
         return map;
      }
      
      public static function getUrlParamsUIDObject(param1:String = "") : Object
      {
         var nowUrl:String = param1;
         var map:Object = new Object();
         if(nowUrl == "" && !ExternalInterface.available)
         {
            return map;
         }
         try
         {
            if(nowUrl == "")
            {
               nowUrl = ExternalInterface.call("function getCookieUID() " + "{" + "var c = document.cookie;" + "name = \'shenjiangshijie_uid\';" + "name1 = \'uid\';" + "var ca = document.cookie.split(\';\');" + "for(var i=0;i < ca.length;i++)" + "{" + "var c = ca[i];" + "c=c.trim();" + "if (c.indexOf(name) >= 0) " + "{" + "var d = c.substring(name.length+1,c.length);" + "if (d.indexOf(name1) >= 0) " + "{" + "d=d.trim();" + "console.log(d.substring(name1.length+1,d.length));" + "return d.substring(name1.length+1,d.length)" + "}" + "}" + "}" + "console.log(0);" + "return 0;" + "}");
               if(nowUrl != "0")
               {
                  map["uid"] = nowUrl;
               }
            }
         }
         catch(error:Error)
         {
         }
         return map;
      }
   }
}

