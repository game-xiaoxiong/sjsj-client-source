package ui.exChange
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class ExChangeSelect extends F_window
   {
      
      public static const TYPE_POST_NEWSPAPER:int = 0;
      
      public static const TYPE_KINGDOM_VIEW:int = 1;
      
      public static const TYPE_ITEM_EXCHANGE:int = 999;
      
      private var m_exchangeType:int;
      
      private var m_typeName:Array;
      
      private var m_txtPage:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_itemNum:int;
      
      public function ExChangeSelect(param1:int)
      {
         m_exchangeType = param1;
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:F_button = null;
         var _loc6_:MovieClip = null;
         var _loc1_:TextField = null;
         var _loc7_:TextFormat = null;
         switch(m_exchangeType)
         {
            case 1:
            case 999:
               m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NJK_ExChange_Select_WithZhenfu") as MovieClip;
               break;
            default:
               m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NJK_ExChange_SelectPanel") as MovieClip;
         }
         m_typeName = [];
         var _loc4_:int = 0;
         var _loc5_:String = "";
         _loc4_ = 1;
         while(true)
         {
            _loc5_ = "fla_mcPackage" + _loc4_.toString();
            _loc6_ = m_mainView[_loc5_] as MovieClip;
            if(!_loc6_)
            {
               break;
            }
            _loc2_ = new F_button(_loc6_["fla_btnPackage"] as SimpleButton);
            _loc1_ = _loc6_["fla_txtName"] as TextField;
            _loc7_ = _loc1_.defaultTextFormat;
            _loc7_.bold = true;
            _loc1_.defaultTextFormat = _loc7_;
            _loc1_.mouseEnabled = false;
            m_typeName[_loc4_] = _loc1_;
            _loc2_.addEventListener("click",onSelectedHandler);
            _loc2_.index = _loc4_;
            _loc4_++;
         }
         m_itemNum = _loc4_ - 1;
         _loc6_ = m_mainView["fla_mcPage"] as MovieClip;
         var _loc3_:SimpleButton = _loc6_["fla_btnPageUp"] as SimpleButton;
         _loc3_.addEventListener("click",onPageUp);
         _loc3_ = _loc6_["fla_btnPageDown"] as SimpleButton;
         _loc3_.addEventListener("click",onPageDown);
         m_txtPage = new F_label(_loc6_["fla_textPage"] as TextField);
         m_maxPage = (ExChangeControl.getInstance().getExchangeDataLength(m_exchangeType) + m_itemNum - 2) / m_itemNum;
         super.createChildren();
         refreshPage();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_loadCompleted)
         {
            this.refreshPage();
         }
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextField = null;
         var _loc4_:Array = null;
         var _loc3_:Object = null;
         m_txtPage.text = m_curPage + "/" + m_maxPage;
         _loc2_ = 1;
         while(_loc2_ <= m_itemNum)
         {
            _loc1_ = m_typeName[_loc2_] as TextField;
            _loc4_ = ExChangeControl.getInstance().getExchangeDataByIndex(m_exchangeType,_loc2_ + (m_curPage - 1) * m_itemNum);
            if(!_loc4_)
            {
               trace(_loc2_ + " type:" + (_loc2_ + (m_curPage - 1) * m_itemNum) + " _arr length 0");
               _loc1_.parent.visible = false;
            }
            else
            {
               _loc3_ = _loc4_[0];
               if(_loc3_ && checkOpen(_loc3_["ShowStart"]))
               {
                  trace(_loc2_ + " type:" + (_loc2_ + (m_curPage - 1) * m_itemNum) + " Open!" + " Start:" + _loc3_["ShowStart"]);
                  _loc1_.text = _loc3_["name"];
                  _loc1_.parent.visible = true;
               }
               else
               {
                  trace(_loc2_ + " type:" + (_loc2_ + (m_curPage - 1) * m_itemNum) + " close!" + " Start:" + _loc3_["ShowStart"]);
                  _loc1_.parent.visible = false;
               }
            }
            _loc2_++;
         }
      }
      
      private function checkOpen(param1:String) : Boolean
      {
         if(!param1 || param1.length == 0)
         {
            return true;
         }
         return DateManage.getInstance().getCheckedTime().time > DateManage.getInstance().getDateByStr(param1).time;
      }
      
      private function onSelectedHandler(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         var _loc2_:F_button = param1.target as F_button;
         var _loc5_:Array = ExChangeControl.getInstance().getExchangeDataByIndex(m_exchangeType,_loc2_.index + (m_curPage - 1) * m_itemNum);
         hide();
         switch(m_exchangeType - 999)
         {
            case 0:
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length)
               {
                  _loc3_.push(_loc5_[_loc4_]["ExchangeID"]);
                  _loc4_++;
               }
               ExChangeControl.getInstance().typeList = _loc3_;
               ExChangeControl.getInstance().openItemInputPanel();
               break;
            default:
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length)
               {
                  _loc3_.push(_loc5_[_loc4_]["id"]);
                  _loc4_++;
               }
               ExChangeControl.getInstance().typeList = _loc3_;
               ExChangeControl.getInstance().openInputPanel();
         }
      }
   }
}

