package func.destinyTrial
{
   import cfg.Global;
   import data.medal.MedalItemData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.destinyTrial.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class LvlRewardRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_name:F_label;
      
      private var m_point:F_label;
      
      private var m_get:int;
      
      private var m_got0:F_button;
      
      private var m_got1:MovieClip;
      
      private var m_grid2:F_absGrid;
      
      private var m_grid3:F_absGrid;
      
      private var m_grids:Array;
      
      private var m_achData:MedalItemData;
      
      private var m_selected:Boolean;
      
      private var m_status:int;
      
      private var m_costMoney:int = 0;
      
      private var m_costItem:PropBaseData;
      
      private var m_exchangeId:int;
      
      private var m_btnGet1:SimpleButton;
      
      private var m_mcGot1:MovieClip;
      
      private var m_btnGet2:SimpleButton;
      
      private var m_mcGot2:MovieClip;
      
      private var m_vecRewardNormal:Vector.<F_absGrid>;
      
      private var m_vecRewardRare:Vector.<F_absGrid>;
      
      private var m_normalStatus:int = 1;
      
      private var m_rareStatus:int = 1;
      
      private var m_mcLock:MovieClip;
      
      private var m_lvl:int;
      
      private var m_hasReward:Boolean;
      
      public function LvlRewardRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new LvlRewardRender();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_LevelRewardRender") as MovieClip;
         m_name = new F_label(m_achRender["fla_txtLvl"]);
         m_btnGet1 = m_achRender["fla_btnGet1"] as SimpleButton;
         m_mcGot1 = m_achRender["fla_mcGot1"] as MovieClip;
         m_mcLock = m_achRender["fla_mcLock"] as MovieClip;
         m_btnGet2 = m_achRender["fla_btnGet2"] as SimpleButton;
         m_mcGot2 = m_achRender["fla_mcGot2"] as MovieClip;
         m_vecRewardNormal = new Vector.<F_absGrid>();
         m_vecRewardRare = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            if(_loc1_ < 3)
            {
               m_vecRewardNormal.push(new F_absGrid(_loc1_,m_achRender["fla_mcIcon" + _loc1_]));
            }
            else
            {
               m_vecRewardRare.push(new F_absGrid(_loc1_,m_achRender["fla_mcIcon" + _loc1_]));
            }
            _loc1_++;
         }
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_btnGet2.addEventListener("click",onGot2ClickHandler);
         m_btnGet1.addEventListener("click",onGot1ClickHandler);
      }
      
      private function removeListener() : void
      {
         m_btnGet2.removeEventListener("click",onGot2ClickHandler);
         m_btnGet1.removeEventListener("click",onGot1ClickHandler);
      }
      
      private function onGot1ClickHandler(param1:MouseEvent) : void
      {
         m_status = m_normalStatus;
         onGotClickHandler(0);
      }
      
      private function onGot2ClickHandler(param1:MouseEvent) : void
      {
         m_status = m_rareStatus;
         onGotClickHandler(1);
      }
      
      private function onGotClickHandler(param1:int) : void
      {
         if(!m_hasReward && param1 == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前没有奖励可领取");
            return;
         }
         if(m_status == 2)
         {
            PromptControl.getInstance().autoDestroyText("未达到领取条件");
            return;
         }
         if(m_status == 0)
         {
            PromptControl.getInstance().autoDestroyText("奖励已领取");
            return;
         }
         Send.sendGetDestinyTrialExchange(m_lvl,param1);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = false;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      private function setRewardItem(param1:Vector.<PropBaseData>, param2:Vector.<F_absGrid>, param3:int = 0) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            if(param1 && _loc4_ < param1.length && param1[_loc4_])
            {
               param2[_loc4_].addOrUpdateIcon(param1[_loc4_]);
               param2[_loc4_].visible = true;
            }
            else
            {
               param2[_loc4_].visible = false;
            }
            _loc4_++;
         }
      }
      
      public function updateAchInfo(param1:LvlRewardData) : void
      {
         if(!param1)
         {
            return;
         }
         this.m_lvl = param1.lvl;
         m_name.text = param1.lvl.toString();
         m_hasReward = false;
         var _loc3_:Vector.<PropBaseData> = param1.normalList;
         var _loc2_:Vector.<PropBaseData> = param1.rareList;
         if(_loc3_ && _loc3_.length > 0)
         {
            m_hasReward = true;
         }
         setRewardItem(_loc3_,m_vecRewardNormal);
         setRewardItem(_loc2_,m_vecRewardRare,1);
         m_normalStatus = param1.normalStatus;
         m_rareStatus = param1.rareStatus;
         m_mcLock.visible = DestinyTrialControl.getInstance().openType == 0;
         m_btnGet1.visible = m_normalStatus != 0;
         m_mcGot1.visible = m_normalStatus == 0;
         m_btnGet2.visible = m_rareStatus != 0 && DestinyTrialControl.getInstance().openType > 0;
         m_mcGot2.visible = m_rareStatus == 0 && DestinyTrialControl.getInstance().openType > 0;
         m_btnGet1.filters = null;
         if(m_normalStatus == 1 || m_normalStatus == 2)
         {
            m_btnGet1.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_btnGet2.filters = null;
         if(m_rareStatus == 1 || m_rareStatus == 2)
         {
            m_btnGet2.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(m_rareStatus == 3 || m_normalStatus == 3)
         {
            DestinyTrialControl.getInstance().hasLevelRewardGet = true;
         }
      }
      
      public function hideGrids() : void
      {
         m_grid2.visible = false;
         m_grid3.visible = false;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 4;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

