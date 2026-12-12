package func.lantern.ui
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.lantern.FestiveLanternControl;
   import ui.adventure.AdventureMapContorl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class FestiveLanternMake extends UIComponent
   {
      
      private const ITEM_LIST:Array = [30090,30091,30092];
      
      private const COUNT_LIST:Array = [1,3,1];
      
      private var m_content:MovieClip;
      
      private var m_filter:Array;
      
      private var m_gridList:Array;
      
      private var m_lableList:Array;
      
      private var m_btnGo:F_button;
      
      private var m_btnMake:F_button;
      
      private var m_btnClose:F_button;
      
      public function FestiveLanternMake()
      {
         super();
         this.hasMask = true;
      }
      
      override protected function measure() : void
      {
         this.measuredHeight = m_content.height;
         this.measuredWidth = m_content.width;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_label = null;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Lantern_MakeLanterns_Mc") as MovieClip;
         this.addElementAt(m_content,0);
         m_gridList = [];
         m_lableList = [];
         _loc1_ = 0;
         while(_loc1_ < ITEM_LIST.length)
         {
            m_gridList.push(new F_absGrid(_loc1_,m_content["fla_mcItem" + (_loc1_ + 1)] as MovieClip));
            _loc2_ = new F_label(m_content["fla_txtCount" + (_loc1_ + 1)] as TextField);
            m_lableList.push(_loc2_);
            _loc1_++;
         }
         m_filter = TextField(m_content["fla_txtCount1"]).filters;
         m_btnGo = new F_button(m_content["fla_btnGo"] as SimpleButton);
         m_btnMake = new F_button(m_content["fla_btnMake"] as SimpleButton);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         this.addAllListener();
         this.updatePanel();
      }
      
      private function addAllListener() : void
      {
         m_btnGo.addEventListener("click",onGo);
         m_btnMake.addEventListener("click",onMake);
         m_btnClose.addEventListener("click",onClose);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         FestiveLanternControl.getInstance().closePanelAll();
         AdventureMapContorl.getInstance().openToPass(198202);
      }
      
      private function onMake(param1:MouseEvent) : void
      {
         FestiveLanternControl.getInstance().requestMakeLantern(1);
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc4_:F_absGrid = null;
         var _loc1_:int = 0;
         var _loc5_:F_label = null;
         _loc2_ = 0;
         while(_loc2_ < m_gridList.length)
         {
            _loc3_ = GameData.g_propList.getProp(ITEM_LIST[_loc2_]);
            _loc4_ = m_gridList[_loc2_];
            _loc4_.addOrUpdateIcon(_loc3_);
            if(_loc3_.curHeapNum > 0)
            {
               _loc4_.enabled = true;
            }
            else
            {
               _loc4_.enabled = false;
            }
            _loc1_ = FestiveLanternControl.getInstance().getPropCountByType(ITEM_LIST[_loc2_]);
            _loc5_ = m_lableList[_loc2_];
            if(COUNT_LIST[_loc2_] > _loc1_)
            {
               _loc5_.htmlText = "<font color=\'#ff0000\'>" + _loc1_ + "/" + COUNT_LIST[_loc2_] + "</font>";
               _loc5_.textField.filters = [];
            }
            else
            {
               _loc5_.htmlText = "<font color=\'#00ff00\'>" + _loc1_ + "/" + COUNT_LIST[_loc2_] + "</font>";
               _loc5_.textField.filters = m_filter;
            }
            _loc2_++;
         }
         if(FestiveLanternControl.getInstance().getLanternCanMakeCount() >= 1)
         {
            m_btnMake.enabled = true;
         }
         else
         {
            m_btnMake.enabled = false;
         }
      }
   }
}

