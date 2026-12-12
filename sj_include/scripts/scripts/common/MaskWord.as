package common
{
   import cfg.Global;
   import cfg.constCFG;
   
   public class MaskWord
   {
      
      private static var m_mapVO:XML;
      
      public static var bResFinish:Boolean = false;
      
      protected var xmllist:XMLList;
      
      protected var xmllistchild:XMLList;
      
      private var m_bShowStar:Boolean = true;
      
      public function MaskWord(param1:Boolean = true)
      {
         super();
         this.m_bShowStar = param1;
         this.LoadFilterXml();
      }
      
      private function LoadFilterXml() : void
      {
         if(!this.IsLoadFinish())
         {
            if(Global.g_ResourcesManager == null)
            {
               return;
            }
            m_mapVO = Global.g_ResourcesManager.getResXML(constCFG.MASK_WORD_FILTER);
            if(null == m_mapVO)
            {
               return;
            }
            bResFinish = true;
         }
      }
      
      public function KeyWord(param1:String, param2:String = null) : String
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc10_:XML = null;
         var _loc12_:RegExp = null;
         if(param1 == null)
         {
            return "无名";
         }
         if(!this.IsLoadFinish())
         {
            this.LoadFilterXml();
            if(!bResFinish)
            {
               return "没有初始化";
            }
         }
         var _loc3_:Boolean = false;
         if(param1.indexOf("*") == -1)
         {
            _loc3_ = false;
         }
         else
         {
            _loc3_ = true;
            _loc5_ = param1.match(/(*)/);
            if(_loc5_ != null)
            {
               _loc4_ = int(_loc5_.length);
            }
         }
         var _loc6_:Array = [];
         var _loc7_:String = "";
         var _loc8_:String = param1;
         var _loc9_:String = "";
         this.xmllist = m_mapVO.children();
         this.xmllistchild = this.xmllist.children();
         for each(_loc10_ in this.xmllistchild)
         {
            if(_loc10_.name().toString() != "filter19")
            {
               _loc12_ = new RegExp(_loc10_,"g");
               _loc9_ = _loc8_.replace(_loc12_,"*");
               if(_loc8_ != _loc9_)
               {
                  _loc6_.push(_loc9_);
                  _loc8_ = _loc9_;
               }
               _loc6_.push(param1.replace(_loc12_,"*"));
            }
         }
         this.Sort(_loc6_);
         if(_loc6_.length > 0)
         {
            _loc7_ = _loc6_[0];
         }
         else
         {
            _loc7_ = param1;
         }
         var _loc11_:RegExp = /^((https?|ftp|news):\/\/)?([a-z]([a-z0-9\-]*[\.。])+([a-z]{2}|aero|arpa|biz|com|coop|edu|gov|info|int|jobs|mil|museum|name|nato|net|org|pro|travel)|(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]))(\/[a-z0-9_\-\.~]+)*(\/([a-z0-9_\-\.]*)(\?[a-z0-9+_\-\.%=&]*)?)?(#[a-z][a-z0-9_]*)?$/;
         return _loc7_.replace(_loc11_,"*");
      }
      
      private function Sort(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < param1.length)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.length - _loc6_ - 1)
            {
               _loc3_ = 0;
               _loc4_ = 0;
               _loc5_ = param1[_loc7_].toString().match(/\*/);
               if(_loc5_ != null)
               {
                  _loc3_ = int(_loc5_.length);
               }
               _loc5_ = param1[_loc7_ + 1].toString().match(/\*/);
               if(_loc5_ != null)
               {
                  _loc4_ = int(_loc5_.length);
               }
               if(param1[_loc7_].toString().length > param1[_loc7_ + 1].toString().length || _loc3_ < _loc4_)
               {
                  _loc2_ = param1[_loc7_];
                  param1[_loc7_] = param1[_loc7_ + 1];
                  param1[_loc7_ + 1] = _loc2_;
               }
               _loc7_++;
            }
            _loc6_++;
         }
      }
      
      public function IsKeyWord(param1:String) : int
      {
         var _loc5_:XML = null;
         var _loc6_:RegExp = null;
         var _loc7_:RegExp = null;
         if(!this.IsLoadFinish())
         {
            this.LoadFilterXml();
            if(!bResFinish)
            {
               return 0;
            }
         }
         var _loc2_:String = param1;
         var _loc3_:XMLList = m_mapVO.children();
         var _loc4_:XMLList = _loc3_.children();
         for each(_loc5_ in _loc4_)
         {
            _loc7_ = new RegExp(_loc5_,"g");
            _loc2_ = _loc2_.replace(_loc7_,"*");
            if(_loc2_ != param1)
            {
               if(_loc5_.name().toString() != "filter19")
               {
                  return 1;
               }
               return 2;
            }
         }
         _loc6_ = /^((https?|ftp|news):\/\/)?([a-z]([a-z0-9\-]*[\.。])+([a-z]{2}|aero|arpa|biz|com|coop|edu|gov|info|int|jobs|mil|museum|name|nato|net|org|pro|travel)|(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]))(\/[a-z0-9_\-\.~]+)*(\/([a-z0-9_\-\.]*)(\?[a-z0-9+_\-\.%=&]*)?)?(#[a-z][a-z0-9_]*)?$/;
         _loc2_ = _loc2_.replace(_loc6_,"*");
         if(_loc2_ != param1)
         {
            return 1;
         }
         return 0;
      }
      
      public function ReplaceUserName(param1:String) : String
      {
         var _loc5_:XML = null;
         var _loc6_:RegExp = null;
         var _loc7_:RegExp = null;
         if(!this.IsLoadFinish())
         {
            this.LoadFilterXml();
            if(!bResFinish)
            {
               return "0";
            }
         }
         var _loc2_:String = param1;
         var _loc3_:XMLList = m_mapVO.children();
         var _loc4_:XMLList = _loc3_.children();
         for each(_loc5_ in _loc4_)
         {
            _loc7_ = new RegExp(_loc5_,"g");
            _loc2_ = _loc2_.replace(_loc7_,"*");
            if(_loc2_ != param1)
            {
               if(_loc5_.name().toString() != "filter19")
               {
                  return _loc2_;
               }
               return "2";
            }
         }
         _loc6_ = /^((https?|ftp|news):\/\/)?([a-z]([a-z0-9\-]*[\.。])+([a-z]{2}|aero|arpa|biz|com|coop|edu|gov|info|int|jobs|mil|museum|name|nato|net|org|pro|travel)|(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]))(\/[a-z0-9_\-\.~]+)*(\/([a-z0-9_\-\.]*)(\?[a-z0-9+_\-\.%=&]*)?)?(#[a-z][a-z0-9_]*)?$/;
         _loc2_ = _loc2_.replace(_loc6_,"*");
         if(_loc2_ != param1)
         {
            return _loc2_;
         }
         return "0";
      }
      
      public function ReplaceKeyWord(param1:String) : String
      {
         var _loc4_:XMLList = null;
         var _loc5_:RegExp = null;
         var _loc6_:RegExp = null;
         var _loc7_:RegExp = null;
         var _loc8_:RegExp = null;
         var _loc9_:RegExp = null;
         var _loc10_:RegExp = null;
         var _loc11_:RegExp = null;
         var _loc12_:RegExp = null;
         var _loc13_:RegExp = null;
         var _loc14_:RegExp = null;
         var _loc15_:RegExp = null;
         var _loc16_:RegExp = null;
         var _loc17_:RegExp = null;
         var _loc18_:RegExp = null;
         var _loc19_:RegExp = null;
         var _loc20_:RegExp = null;
         var _loc21_:RegExp = null;
         var _loc22_:RegExp = null;
         var _loc23_:RegExp = null;
         if(!this.IsLoadFinish())
         {
            return "没有初始化";
         }
         var _loc2_:String = param1;
         var _loc3_:int = this.IsKeyWord(param1);
         if(0 != _loc3_)
         {
            _loc4_ = m_mapVO.children();
            _loc5_ = new RegExp(new XMLList(_loc4_.filter1),"g");
            _loc2_ = _loc2_.replace(_loc5_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc6_ = new RegExp(new XMLList(_loc4_.filter2),"g");
            _loc2_ = _loc2_.replace(_loc6_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc7_ = new RegExp(new XMLList(_loc4_.filter3),"g");
            _loc2_ = _loc2_.replace(_loc7_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc8_ = new RegExp(new XMLList(_loc4_.filter4),"g");
            _loc2_ = _loc2_.replace(_loc8_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc9_ = new RegExp(new XMLList(_loc4_.filter5),"g");
            _loc2_ = _loc2_.replace(_loc9_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc10_ = new RegExp(new XMLList(_loc4_.filter6),"g");
            _loc2_ = _loc2_.replace(_loc10_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc11_ = new RegExp(new XMLList(_loc4_.filter7),"g");
            _loc2_ = _loc2_.replace(_loc11_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc12_ = new RegExp(new XMLList(_loc4_.filter8),"g");
            _loc2_ = _loc2_.replace(_loc12_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc13_ = new RegExp(new XMLList(_loc4_.filter9),"g");
            _loc2_ = _loc2_.replace(_loc13_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc14_ = new RegExp(new XMLList(_loc4_.filter10),"g");
            _loc2_ = _loc2_.replace(_loc14_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc15_ = new RegExp(new XMLList(_loc4_.filter11),"g");
            _loc2_ = _loc2_.replace(_loc15_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc16_ = new RegExp(new XMLList(_loc4_.filter12),"g");
            _loc2_ = _loc2_.replace(_loc16_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc17_ = new RegExp(new XMLList(_loc4_.filter13),"g");
            _loc2_ = _loc2_.replace(_loc17_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc18_ = new RegExp(new XMLList(_loc4_.filter14),"g");
            _loc2_ = _loc2_.replace(_loc18_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc19_ = new RegExp(new XMLList(_loc4_.filter15),"g");
            _loc2_ = _loc2_.replace(_loc19_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc20_ = new RegExp(new XMLList(_loc4_.filter16),"g");
            _loc2_ = _loc2_.replace(_loc20_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc21_ = new RegExp(new XMLList(_loc4_.filter17),"g");
            _loc2_ = _loc2_.replace(_loc21_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc22_ = new RegExp(new XMLList(_loc4_.filter18),"g");
            _loc2_ = _loc2_.replace(_loc22_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
            _loc23_ = /^((https?|ftp|news):\/\/)?([a-z]([a-z0-9\-]*[\.。])+([a-z]{2}|aero|arpa|biz|com|coop|edu|gov|info|int|jobs|mil|museum|name|nato|net|org|pro|travel)|(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]))(\/[a-z0-9_\-\.~]+)*(\/([a-z0-9_\-\.]*)(\?[a-z0-9+_\-\.%=&]*)?)?(#[a-z][a-z0-9_]*)?$/;
            _loc2_ = _loc2_.replace(_loc23_,"*");
            if(_loc2_ != param1 && !this.m_bShowStar)
            {
               _loc2_ = _loc2_.replace("*","");
            }
         }
         return _loc2_;
      }
      
      public function IsLoadFinish() : Boolean
      {
         return bResFinish;
      }
   }
}

