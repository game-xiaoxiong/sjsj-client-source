package data.versionData
{
   import Loading.LoadingConf;
   import errors.SystemError;
   import flash.utils.ByteArray;
   
   public class Version
   {
      
      private static var _resVersion:String;
      
      private static var s_Version:Version = new Version();
      
      private var m_v1:int;
      
      private var m_v2:int;
      
      private var m_v3:int;
      
      private var m_v4:int;
      
      private var m_versionName:String = "";
      
      public function Version()
      {
         super();
         if(Boolean(s_Version))
         {
            throw new SystemError(SystemError.SYS_SINGLE_CLASS);
         }
      }
      
      public static function setVersion(param1:int, param2:int, param3:int, param4:int) : void
      {
         s_Version.m_v1 = param1;
         s_Version.m_v2 = param2;
         s_Version.m_v3 = param3;
         s_Version.m_v4 = param4;
      }
      
      public static function getVersionStr() : String
      {
         return s_Version.m_v1.toString() + "." + s_Version.m_v2.toString() + "." + s_Version.m_v3.toString() + "." + s_Version.m_v4.toString();
      }
      
      public static function getVersionLoadStr() : String
      {
         return "_" + s_Version.m_v1.toString() + "_" + s_Version.m_v2.toString() + "_" + s_Version.m_v3.toString() + "_" + s_Version.m_v4.toString() + ".";
      }
      
      public static function getLocalVersion() : String
      {
         return "";
      }
      
      public static function replaceCfgUrl(param1:String) : String
      {
         if(!LoadingConf.g_releaseVer)
         {
            return param1;
         }
         if(LoadingConf.g_releaseVer && LoadingConf.g_insideVer)
         {
            return param1 + "?v=" + Math.random();
         }
         return param1.replace(".",getVersionLoadStr());
      }
      
      public static function replaceUrl(param1:String) : String
      {
         if(!LoadingConf.g_releaseVer)
         {
            return param1 + "?v=" + Math.random();
         }
         if(LoadingConf.g_releaseVer && LoadingConf.g_insideVer)
         {
            return param1.replace(".",getVersionLoadStr());
         }
         return param1.replace(".",getVersionLoadStr());
      }
      
      public static function replaceVersioinUrl(param1:String) : String
      {
         if(!LoadingConf.g_releaseVer)
         {
            return param1;
         }
         if(LoadingConf.g_isMobile)
         {
            if(LoadingConf.g_loadInside)
            {
               if(param1.indexOf("sj_code") >= 0)
               {
                  return "sj_code.swf";
               }
               if(param1.indexOf("main_2_379_0_143824.swf") >= 0 && Boolean(param1.indexOf(".swf")))
               {
                  return "main.swf";
               }
            }
            return LoadingConf.g_mobileResURL + param1;
         }
         if(_resVersion != null && _resVersion != "")
         {
            return _resVersion + "/" + param1;
         }
         return param1;
      }
      
      public static function getVersionByte() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeByte(s_Version.m_v1);
         _loc1_.writeByte(s_Version.m_v2);
         _loc1_.writeByte(s_Version.m_v3);
         _loc1_.writeByte(s_Version.m_v4);
         return _loc1_;
      }
      
      public static function getVersionName() : String
      {
         return s_Version.m_versionName;
      }
      
      public static function setVersionName(param1:String) : void
      {
         if(param1 != "")
         {
            _resVersion = param1;
            s_Version.m_versionName = "?v=" + param1;
         }
      }
   }
}

