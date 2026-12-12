package func.dongzhuoExchange.panel
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.mallActivity.MallMainViewControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class DongzhuoExchangePanel extends CommonWindow
   {
      
      private static var button_num:int;
      
      private static var item_num:int = 0;
      
      private var m_itemList:Array;
      
      private var m_bagNumLabel:F_label;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_cur_pg:int = 1;
      
      private var dongzhuoExchangeItem:DongzhuoExchangeItem;
      
      public function DongzhuoExchangePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "DongzhuoExchange";
         mainViewClass = "SJ_Dongzhuo_Exchange";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_button = null;
         if(m_mainView)
         {
            if(m_mainView["fla_btnPrePage"] || m_mainView["fla_btnNextPage"])
            {
               m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
               m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
               m_prePageBtn.addEventListener("click",onPrePageBtnClick);
               m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
               this.m_bagNumLabel = new F_label(m_mainView["fla_textPageNum"]);
               this.m_bagNumLabel.text = m_cur_pg + "  /  " + "2";
            }
            this.m_cur_pg = 1;
            button_num = 0;
            while(m_mainView["fla_btnGo" + button_num])
            {
               _loc1_ = new F_button(m_mainView["fla_btnGo" + button_num] as SimpleButton);
               _loc1_.index = button_num;
               _loc1_.addEventListener("click",onGo);
               button_num = button_num + 1;
            }
            m_itemList = [];
            item_num;
            while(m_mainView["fla_mcExchangeItem" + item_num])
            {
               m_itemList.push(new DongzhuoExchangeItem(m_mainView["fla_mcExchangeItem" + item_num] as MovieClip,DongzhuoExchangeData.getExchangeDataByIndex(item_num)));
               item_num = item_num + 1;
            }
         }
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switch(int(_loc2_.index))
         {
            case 0:
               AdventureMapContorl.getInstance().openToPass(215202);
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(216502);
               this.hide();
               break;
            case 2:
               AdventureMapContorl.getInstance().openToPass(225212);
               break;
            case 3:
               MallMainViewControl.getInstance().openToTab(1,1);
         }
         this.hide();
      }
      
      private function onItemNumChanged(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 22003 || _loc2_ == 22004)
         {
            this.updateWhenMainDataChange();
         }
      }
      
      override protected function abs_addInit() : void
      {
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemNumChanged);
      }
      
      override protected function abs_removeInit() : void
      {
         Global.g_LocalEvents.removeEventListener("updatePackNum",onItemNumChanged);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         for each(var _loc1_:DongzhuoExchangeItem in m_itemList)
         {
            _loc1_.updateStatus();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         this.updateWhenMainDataChange();
         this.abs_addInit();
         m_cur_pg = 1;
         updateData();
      }
      
      public function forceToUpdate() : void
      {
         updateWhenMainDataChange();
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         this.updateWhenMainDataChange();
         if(m_cur_pg > 1)
         {
            m_cur_pg -= 1;
            updateData();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         this.updateWhenMainDataChange();
         if(m_cur_pg < DongzhuoExchangeData.getMaxPage())
         {
            m_cur_pg += 1;
            updateData();
         }
      }
      
      public function updateData() : void
      {
         var _loc2_:DongzhuoExchangeData = null;
         var _loc6_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc5_:int = DongzhuoExchangeData.getExchangeDataLength();
         var _loc3_:int = (m_cur_pg - 1) * 7 + 1;
         var _loc1_:int = m_cur_pg * 7;
         var _loc4_:int = 0;
         _loc6_ = _loc3_;
         while(_loc6_ <= _loc1_)
         {
            _loc2_ = DongzhuoExchangeData.getExchangeDataById(_loc6_);
            if(_loc2_)
            {
               (m_itemList[_loc4_] as DongzhuoExchangeItem).setShow(true);
               (m_itemList[_loc4_] as DongzhuoExchangeItem).setData(_loc2_);
            }
            else
            {
               (m_itemList[_loc4_] as DongzhuoExchangeItem).setShow(false);
            }
            _loc4_++;
            _loc6_++;
         }
         this.m_bagNumLabel.text = m_cur_pg + " / " + DongzhuoExchangeData.getMaxPage();
      }
   }
}

