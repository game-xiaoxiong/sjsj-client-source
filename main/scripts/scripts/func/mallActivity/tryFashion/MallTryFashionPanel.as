package func.mallActivity.tryFashion
{
   import cfg.constCFG;
   import control.mall.MallData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_playerName;
   
   public class MallTryFashionPanel
   {
      
      protected var m_content:MovieClip;
      
      private var m_roleView:MallTryFashionRoleView;
      
      private var m_playerName:F_playerName;
      
      private var m_btnRecover:F_button;
      
      private var m_btnSave:F_button;
      
      private var m_btnPreItem:F_button;
      
      private var m_btnNextItem:F_button;
      
      private var m_btnRandom:SimpleButton;
      
      private var m_recordItems:Vector.<MallTryRecordItem>;
      
      private var m_curPage:int;
      
      private const m_maxPage:int = 2;
      
      private var m_strSign:String = "mall";
      
      public function MallTryFashionPanel(param1:MovieClip, param2:String)
      {
         super();
         m_content = param1;
         m_strSign = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_roleView = new MallTryFashionRoleView(m_content["fla_mcRoleView"] as MovieClip,m_strSign);
         m_playerName = new F_playerName(m_content["fla_txtPlayerName"] as TextField);
         m_playerName.update(GameData.me);
         m_btnRecover = new F_button(m_content["fla_btnRecover"] as SimpleButton);
         m_btnSave = new F_button(m_content["fla_btnSave"] as SimpleButton);
         m_btnPreItem = new F_button(m_content["fla_btnPreItem"] as SimpleButton);
         m_btnNextItem = new F_button(m_content["fla_btnNextItem"] as SimpleButton);
         m_btnRandom = m_content["fla_btnRandom"] as SimpleButton;
         m_recordItems = new Vector.<MallTryRecordItem>();
         _loc1_ = 0;
         while(_loc1_ <= 2)
         {
            m_recordItems.push(new MallTryRecordItem(_loc1_,m_content["fla_mcViewItem" + _loc1_]));
            _loc1_++;
         }
         addAllListener();
      }
      
      private function addAllListener() : void
      {
         m_btnRecover.addEventListener("click",onRecover);
         m_btnSave.addEventListener("click",onSave);
         m_btnPreItem.addEventListener("click",onClickPreItem);
         m_btnNextItem.addEventListener("click",onClickNextItem);
         m_btnRandom.addEventListener("click",onClickRandom);
      }
      
      private function removeAllListener() : void
      {
         m_btnRecover.removeEventListener("click",onRecover);
         m_btnSave.removeEventListener("click",onSave);
         m_btnPreItem.removeEventListener("click",onClickPreItem);
         m_btnNextItem.removeEventListener("click",onClickNextItem);
      }
      
      private function onRecover(param1:MouseEvent) : void
      {
         MallTryFashionControl.getInstance().clearData();
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         MallTryConfirmControl.getInstance().openPanelAtMall();
      }
      
      private function onClickRandom(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MallData = null;
         MallTryFashionControl.getInstance().suit = null;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc2_ = MallRandomDataControl.getInstance().getRandomDataByType(constCFG.Suit_Id_Map[_loc3_]);
            if(_loc3_ == 4 && Math.random() < 0.2)
            {
               MallTryFashionControl.getInstance().clearTryFashionDataByIndex(_loc3_);
            }
            else
            {
               MallTryFashionControl.getInstance().setTryFashionData(_loc2_);
            }
            _loc3_++;
         }
      }
      
      private function onClickPreItem(param1:MouseEvent) : void
      {
         var _loc2_:int = MallTryFashionControl.getInstance().sizeOfTryRecord() - 1;
         if(m_curPage > 0)
         {
            m_curPage = m_curPage - 1;
         }
         else
         {
            m_curPage = _loc2_;
         }
         updateRecordPanel();
      }
      
      private function onClickNextItem(param1:MouseEvent) : void
      {
         var _loc2_:int = MallTryFashionControl.getInstance().sizeOfTryRecord() - 1;
         if(m_curPage < _loc2_)
         {
            m_curPage = m_curPage + 1;
         }
         else
         {
            m_curPage = 0;
         }
         updateRecordPanel();
      }
      
      public function changeIndex() : void
      {
         var _loc1_:int = MallTryFashionControl.getInstance().sizeOfTryRecord();
         if(_loc1_ <= 2 + 1)
         {
            m_curPage = 0;
         }
         else
         {
            m_curPage = getValue(MallTryFashionControl.getInstance().m_tryRecordCurIndex - (2 + 1),_loc1_);
         }
         updateRecordPanel();
      }
      
      public function updateFashionPanel() : void
      {
         m_roleView.updatePanel();
      }
      
      public function updateRecordPanel() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MallData = null;
         trace("当前奇妙衣橱页数" + m_curPage);
         var _loc1_:int = MallTryFashionControl.getInstance().sizeOfTryRecord();
         _loc3_ = 0;
         while(_loc3_ <= 2)
         {
            if(_loc3_ < _loc1_)
            {
               _loc2_ = MallTryFashionControl.getInstance().getTryRecordByIndex(getValue(_loc3_ + m_curPage,_loc1_));
               m_recordItems[_loc3_].resetData(_loc2_);
            }
            else
            {
               m_recordItems[_loc3_].resetData(null);
            }
            _loc3_++;
         }
      }
      
      private function getValue(param1:int, param2:int) : int
      {
         if(param1 >= param2)
         {
            return int(param1 - param2);
         }
         if(param1 < 0)
         {
            return int(param1 + param2);
         }
         return param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

