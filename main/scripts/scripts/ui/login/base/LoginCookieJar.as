package ui.login.base
{
   import com.cookie.CookieJar;
   import wx.collections.ArrayCollection;
   
   public class LoginCookieJar
   {
      
      public static const saveTime:uint = 432000;
      
      public function LoginCookieJar()
      {
         super();
      }
      
      public static function getCookie(param1:ArrayCollection, param2:ArrayCollection) : void
      {
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc9_:Object = null;
         var _loc5_:int = 0;
         var _loc4_:Date = null;
         _loc7_ = 0;
         while(_loc7_ < 5)
         {
            _loc3_ = "user" + _loc7_ + "_Info";
            _loc6_ = CookieJar.getCookie(_loc3_) as String;
            if(_loc6_)
            {
               _loc8_ = _loc6_.split("_");
               _loc5_ = 0;
               if(_loc8_[_loc5_] != "")
               {
                  _loc9_ = {};
                  _loc9_.name = _loc8_[_loc5_];
                  _loc5_++;
                  if(_loc8_[_loc5_] && _loc8_[_loc5_] != "")
                  {
                     _loc9_.passWord = _loc8_[_loc5_];
                  }
                  else
                  {
                     _loc9_.passWord = null;
                  }
                  _loc5_++;
                  if(_loc8_[_loc5_] && _loc8_[_loc5_] != "")
                  {
                     _loc9_.time = _loc8_[_loc5_];
                     _loc4_ = new Date();
                     if(_loc9_.time + 432000 > uint(_loc4_.getTime() / 1000))
                     {
                        param1.addItem(_loc9_);
                        param2.addItem(_loc9_.name);
                     }
                  }
                  else
                  {
                     _loc9_.time = null;
                  }
               }
            }
            _loc7_++;
         }
      }
      
      public static function setCookie(param1:ArrayCollection) : void
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc3_:Object = null;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc2_ = "user" + _loc5_ + "_Info";
            if(param1.length > _loc5_)
            {
               _loc3_ = param1[_loc5_];
               if(!_loc3_.passWord)
               {
                  _loc3_.passWord = "";
               }
               _loc4_ = _loc3_.name + "_" + _loc3_.passWord + "_" + _loc3_.time;
               CookieJar.setCookie(_loc2_,_loc4_,5);
            }
            _loc5_++;
         }
      }
      
      public static function clearCookie() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = "user" + _loc2_ + "_Info";
            CookieJar.deleteCookie(_loc1_);
            _loc2_++;
         }
      }
   }
}

