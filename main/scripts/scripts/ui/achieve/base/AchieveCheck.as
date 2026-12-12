package ui.achieve.base
{
   import cfg.Global;
   import control.AchieveControl;
   import data.medal.MedalItemData;
   import data.medal.MedalModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.achieve.Send;
   import ui.WindowNotClose;
   import uiComponent.button.F_button;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class AchieveCheck extends WindowNotClose
   {
      
      private var m_render:MovieClip;
      
      private var m_name:F_label;
      
      private var m_output:MovieClip;
      
      private var m_close:F_button;
      
      private var m_scroll:F_scrollBar;
      
      private var m_panel:AchieveCheckPanel;
      
      private var m_achPropList:Vector.<MedalItemData>;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_achPanel:AchieveCheckPanel;
      
      private var m_isDataChanged:Boolean;
      
      public function AchieveCheck()
      {
         super();
         initUI();
      }
      
      public function openInit() : void
      {
         initListerner();
         Send.getAchList();
      }
      
      private function initUI() : void
      {
         m_render = Global.g_ResourcesManager.getResForDisObj("SJ_honor") as MovieClip;
         m_close = new F_button(m_render["fla_mcHonor"]["fla_btnClose"]);
         m_panel = new AchieveCheckPanel(m_render["fla_mcOutputLayer"],m_render["fla_mcHonor"]["fla_mcScroll"]);
         m_panel.visible = true;
         m_panel.itemRenderer = new AchieveCheckRender();
         Global.g_LocalEvents.addEventListener("ACHIEVE_GET_REMAIN_ACH",updateAchList);
         m_panel.addEventListener("itemClick",onAchRenderClickHandler);
         addElement(m_render);
      }
      
      public function updateAchList(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         m_achPropList = MedalModel.getInstance().medalItemList;
         if(!m_achPropList)
         {
            return;
         }
         m_dataProvider = new ArrayCollection();
         _loc2_ = 0;
         while(_loc2_ < m_achPropList.length)
         {
            m_achPropList[_loc2_].isSelected = false;
            if(m_achPropList[_loc2_].type == 1)
            {
               m_dataProvider.addItem(m_achPropList[_loc2_]);
            }
            _loc2_++;
         }
         m_panel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      private function onAchRenderClickHandler(param1:ItemClickEvent) : void
      {
         var _loc3_:* = null;
         var _loc2_:int = 0;
         m_dataProvider = new ArrayCollection();
         _loc2_ = 0;
         while(_loc2_ < m_achPropList.length)
         {
            if(_loc2_ == param1.index - 1)
            {
               m_achPropList[_loc2_].isSelected = true;
            }
            else
            {
               m_achPropList[_loc2_].isSelected = false;
            }
            if(m_achPropList[_loc2_].type == 1)
            {
               m_dataProvider.addItem(m_achPropList[_loc2_]);
            }
            _loc2_++;
         }
         m_panel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      private function initListerner() : void
      {
         m_close.addDisObjectEventListener("click",onCloseBtnClick);
         Global.g_LocalEvents.addEventListener("ACHIEVE_GET_REMAIN_ACH",updateAchList);
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         AchieveControl.getInstance().closeAchieveCheckPanel();
      }
      
      private function removeListerner() : void
      {
         m_close.removeDisObjectEventListener("click",onCloseBtnClick);
         Global.g_LocalEvents.removeEventListener("ACHIEVE_GET_REMAIN_ACH",updateAchList);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

