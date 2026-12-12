package ui.login.base
{
   import cookie.CookieShared;
   import ui.login.ViewLoginInput;
   import wx.collections.ArrayCollection;
   
   public class LoginCookieSO
   {
      
      private var m_allUser:ArrayCollection;
      
      private var m_allUserName:ArrayCollection;
      
      private var m_cookieSO:CookieShared;
      
      public function LoginCookieSO()
      {
         super();
      }
      
      public function init() : void
      {
         if(!this.m_cookieSO)
         {
            this.m_cookieSO = new CookieShared("SJ_UsersInfo",31104000);
         }
         else
         {
            trace("用户信息SharedObject已创建");
         }
      }
      
      public function getAllUserInfo() : ArrayCollection
      {
         if(!this.m_allUser)
         {
            this.getCookie();
         }
         return this.m_allUser;
      }
      
      public function getAllUserName() : ArrayCollection
      {
         if(!this.m_allUserName)
         {
            this.getCookie();
         }
         return this.m_allUserName;
      }
      
      public function getCookie() : void
      {
         var _loc3_:int = 0;
         var _loc1_:String = null;
         var _loc2_:Object = null;
         if(!this.m_cookieSO)
         {
            this.init();
         }
         if(this.m_allUser)
         {
            return;
         }
         this.m_allUser = new ArrayCollection();
         if(this.m_allUserName)
         {
            return;
         }
         this.m_allUserName = new ArrayCollection();
         _loc1_ = "user" + _loc3_ + "_Info";
         this.m_cookieSO.clearTimeOut();
         while(this.m_cookieSO.contains(_loc1_))
         {
            _loc2_ = this.m_cookieSO.get(_loc1_);
            _loc3_++;
            _loc1_ = "user" + _loc3_ + "_Info";
            if(_loc2_.name)
            {
               this.m_allUserName.addItem(_loc2_.name);
               this.m_allUser.addItem(_loc2_);
            }
         }
      }
      
      public function setCookie() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         if(!this.m_cookieSO || !this.m_allUser)
         {
            return;
         }
         this.m_cookieSO.clear();
         _loc2_ = 0;
         while(_loc2_ < this.m_allUser.length)
         {
            if(_loc2_ >= 5)
            {
               break;
            }
            _loc1_ = "user" + _loc2_ + "_Info";
            this.m_cookieSO.put(_loc1_,this.m_allUser.source[_loc2_]);
            _loc2_++;
         }
      }
      
      public function setCurrUser(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(!this.m_allUser)
         {
            this.getCookie();
         }
         _loc4_ = 0;
         while(_loc4_ < this.m_allUser.length)
         {
            _loc3_ = this.m_allUser.source[_loc4_];
            if(_loc3_.name == param1.name)
            {
               this.m_allUser.removeItemAt(_loc4_);
            }
            _loc4_++;
         }
         if(ViewLoginInput.deletedUserId && ViewLoginInput.deletedUserId == param1.name)
         {
            if(this.m_allUser.length > 0)
            {
               param1 = this.m_allUser[0];
               this.m_allUser.removeItemAt(0);
            }
         }
         var _loc2_:Date = new Date();
         param1.time = uint(_loc2_.getTime() / 1000);
         this.m_allUser.addItemAt(param1,0);
         this.setCookie();
      }
   }
}

