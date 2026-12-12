package func.mallActivity.tryFashion
{
   import cfg.Global;
   import control.HintTextControl;
   import control.mall.MallData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.mall.MallSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MallTryConfirmPanel extends F_window
   {
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_data:Vector.<MallData>;
      
      private var m_mark:Array;
      
      private var m_btnPrePage:F_button;
      
      private var m_btnNextPage:F_button;
      
      private var m_btnBuyAll:F_button;
      
      private var m_txtCurPage:F_label;
      
      private var m_txtTotalNum:F_label;
      
      private var m_txtTotalCost:F_label;
      
      private var m_item:Vector.<MallTryConfirmItem>;
      
      public function MallTryConfirmPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["Mall_QuickBuy"];
         m_mark = [];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Mall_Buy_Confirm") as MovieClip;
         m_btnPrePage = new F_button(m_mainView["fla_btnPrePage"] as SimpleButton);
         m_btnNextPage = new F_button(m_mainView["fla_btnNextPage"] as SimpleButton);
         m_btnBuyAll = new F_button(m_mainView["fla_btnBuyAll"] as SimpleButton);
         m_txtCurPage = new F_label(m_mainView["fla_txtCurPage"] as TextField);
         m_txtTotalNum = new F_label(m_mainView["fla_txtTotalNum"] as TextField);
         m_txtTotalCost = new F_label(m_mainView["fla_txtTotalCost"] as TextField);
         m_curPage = 1;
         m_item = new Vector.<MallTryConfirmItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_item.push(new MallTryConfirmItem(m_mainView["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         updatePanel();
         addAllListener();
         super.createChildren();
      }
      
      private function addAllListener() : void
      {
         m_btnPrePage.addEventListener("click",onPageUp);
         m_btnNextPage.addEventListener("click",onPageDown);
         m_btnBuyAll.addEventListener("click",onBuyAll);
      }
      
      private function removeAllListener() : void
      {
         m_btnPrePage.removeEventListener("click",onPageUp);
         m_btnNextPage.removeEventListener("click",onPageDown);
         m_btnBuyAll.removeEventListener("click",onBuyAll);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         updatePanel();
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         updatePanel();
      }
      
      private function onBuyAll(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         this.hide();
         var _loc4_:int = int(m_data.length);
         var _loc5_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(m_mark[_loc3_] == true)
            {
               if(FashionDataControl.getInstance().checkHasItem(m_data[_loc3_].prop.itemId))
               {
                  PromptControl.getInstance().autoDestroyText("你已经拥有时装:" + m_data[_loc3_].prop.name + ",无需再次购买");
               }
               else
               {
                  _loc2_ = [];
                  _loc2_["mallId"] = m_data[_loc3_].mallID;
                  _loc2_["index"] = m_data[_loc3_].index;
                  _loc2_["num"] = 1;
                  _loc5_.push(_loc2_);
               }
            }
            _loc3_++;
         }
         _loc4_ = int(_loc5_.length);
         if(_loc4_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你没有选择任何时装");
            return;
         }
         if(FashionDataControl.getInstance().getEmptyStationCount() < _loc4_)
         {
            HintTextControl.getInstance().showMsgById(805);
            return;
         }
         PromptControl.getInstance().autoDestroyText("购买的时装请在时装背包中查看！");
         MallSend.buyMultiItem(_loc5_);
      }
      
      public function setData(param1:Vector.<MallData>) : void
      {
         var _loc2_:int = 0;
         m_data = param1;
         if(m_data != null)
         {
            _loc2_ = 0;
            while(_loc2_ < m_data.length)
            {
               m_mark[_loc2_] = true;
               _loc2_++;
            }
         }
      }
      
      public function cancelOrBuyItem(param1:int, param2:Boolean) : void
      {
         m_mark[param1] = param2;
         this.updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:MallData = null;
         if(m_data == null)
         {
            return;
         }
         var _loc4_:int = int(m_data.length);
         m_maxPage = (_loc4_ + 1) / 2;
         if(m_curPage < 1)
         {
            m_curPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         m_txtCurPage.text = m_curPage + "/" + m_maxPage;
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(m_mark[_loc3_] == true)
            {
               _loc1_ = m_data[_loc3_];
               if(FashionDataControl.getInstance().checkHasItem(_loc1_.prop.itemId))
               {
                  PromptControl.getInstance().autoDestroyText("你已经拥有时装:" + _loc1_.prop.name + ",无需再次购买");
                  m_mark[_loc3_] = false;
               }
               else
               {
                  _loc2_ += _loc1_.price;
                  _loc5_++;
               }
            }
            _loc3_++;
         }
         m_txtTotalNum.text = String(_loc5_);
         m_txtTotalCost.text = String(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = (m_curPage - 1) * 2 + _loc3_;
            (m_item[_loc3_] as MallTryConfirmItem).id = _loc2_;
            (m_item[_loc3_] as MallTryConfirmItem).status = getUsefulByIndex(_loc2_);
            (m_item[_loc3_] as MallTryConfirmItem).resetItem(getDataByIndex(_loc2_));
            _loc3_++;
         }
      }
      
      private function getUsefulByIndex(param1:int) : Boolean
      {
         if(param1 < 0)
         {
            return false;
         }
         if(param1 >= m_data.length)
         {
            return false;
         }
         return m_mark[param1];
      }
      
      private function getDataByIndex(param1:int) : MallData
      {
         if(param1 < 0)
         {
            return null;
         }
         if(param1 >= m_data.length)
         {
            return null;
         }
         return m_data[param1];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         addAllListener();
         updatePanel();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeAllListener();
      }
   }
}

