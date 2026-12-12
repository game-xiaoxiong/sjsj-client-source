package func.awake.newItem
{
   import cfg.Global;
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import func.awake.AwakeControll;
   import func.awake.AwakeData;
   import func.awake.item.AwakeContent;
   import func.awake.item.IAwakeContent;
   import net.protocol.awake.AwakeSend;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class AwakeContent5 extends AwakeContent implements IAwakeContent
   {
      
      private var m_txtFireNum:F_label;
      
      private var m_btnReMake:F_button;
      
      private var m_btnExch:F_button;
      
      private var m_btnGetReward:F_button;
      
      private var m_btnEnter1:F_button;
      
      private var m_btnOpen:F_button;
      
      private var m_btnOpen1:F_button;
      
      private var m_txtEnter1:F_label;
      
      private var m_txtEnter2:F_label;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtComp:F_label;
      
      private var m_mcWeapon:MovieClip;
      
      private var m_mcWeapon1:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_spriteMask:Sprite;
      
      public function AwakeContent5(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         _loc2_ = new F_absGrid(0,m_mcView["fla_mcShowGrid"]);
         _loc1_ = GameData.g_propList.getProp(22158);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         _loc2_ = new F_absGrid(1,m_mcView["fla_mcShowGrid1"]);
         _loc1_ = GameData.g_propList.getProp(30172);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         m_txtFireNum = new F_label(m_mcView["fla_txtItemNum"]);
         m_txtFireNum.text = "";
         m_btnReMake = new F_button(m_mcView["fla_btnReMake"]);
         m_btnReMake.addEventListener("click",onClickReMake);
         m_btnExch = new F_button(m_mcView["fla_btnExch"]);
         m_btnExch.addEventListener("click",onClickReMake);
         m_btnExch.visible = false;
         m_btnGetReward = new F_button(m_mcView["fla_btnGetReward"]);
         m_btnGetReward.addEventListener("click",onClickgetReward);
         m_btnEnter1 = new F_button(m_mcView["fla_btnEnter1"]);
         m_btnEnter1.addEventListener("click",onClickEnter1);
         m_btnOpen = new F_button(m_mcView["fla_btnOpen"]);
         m_btnOpen.addEventListener("click",onOpen);
         m_btnOpen1 = new F_button(m_mcView["fla_btnOpen1"]);
         m_btnOpen1.addEventListener("click",onOpen);
         m_txtEnter1 = new F_label(m_mcView["fla_txtEnterNum1"]);
         m_txtEnter1.text = "";
         m_mcProgress = m_mcView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcHasGet = m_mcView["fla_mcGetItem0"];
         m_mcHasGet.visible = false;
         m_txtComp = new F_label(m_mcView["fla_txtComplete"]);
         m_txtComp.text = "";
         m_mcWeapon = m_mcView["fla_mcWeapon"];
         m_mcWeapon1 = m_mcView["fla_mcWeapon1"];
         m_mcWeapon.filters = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,0.8,0])];
         m_spriteMask = new Sprite();
         m_spriteMask.x = m_mcWeapon.x;
         m_spriteMask.y = m_mcWeapon.y;
         m_spriteMask.graphics.beginFill(4095);
         m_spriteMask.graphics.drawRect(0,-40,m_mcWeapon.width + 40,m_mcWeapon.height + 40);
         m_spriteMask.graphics.endFill();
         m_mcWeapon.mask = m_spriteMask;
         m_mcView.addChild(m_spriteMask);
      }
      
      override public function updateView() : void
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         if(m_mcView == null)
         {
            return;
         }
         _loc5_ = int(AdventureModel.getInstance().getEvaluateById(160451));
         if(CacheData.getInstance().getCache("NEWSTORY") != 3)
         {
            m_mcWeapon.visible = false;
            m_mcWeapon1.visible = false;
            m_btnGetReward.appGrey(true);
            m_btnReMake.appGrey(true);
            m_btnEnter1.appGrey(true);
            return;
         }
         m_mcWeapon.visible = true;
         m_mcWeapon1.visible = true;
         m_btnOpen.visible = false;
         m_btnGetReward.appGrey(false);
         m_btnReMake.appGrey(false);
         m_btnEnter1.appGrey(false);
         if(m_mcWeapon)
         {
            m_mcWeapon.gotoAndPlay(1);
            m_mcWeapon1.gotoAndPlay(1);
         }
         var _loc4_:int = AwakeData.instance.getAwakeFireByIndex(AwakeData.instance.index);
         m_txtFireNum.text = _loc4_.toString();
         var _loc2_:Boolean = AwakeData.instance.isComplete();
         if(!_loc2_ && _loc4_ > 0)
         {
            m_btnReMake.appGrey(false);
         }
         else
         {
            m_btnReMake.appGrey(true);
         }
         if(_loc2_)
         {
            _loc1_ = AwakeData.instance.getAwakeRewardByIndex(AwakeData.instance.index);
            if(_loc1_ == 0)
            {
               m_btnGetReward.visible = true;
               m_btnGetReward.appGrey(false);
               m_mcHasGet.visible = false;
            }
            else
            {
               m_mcHasGet.visible = true;
               m_btnGetReward.visible = false;
               m_btnExch.visible = true;
               m_btnReMake.visible = false;
            }
         }
         else
         {
            m_btnGetReward.visible = true;
            m_btnGetReward.appGrey(true);
            m_mcHasGet.visible = false;
         }
         _loc5_ = AwakeData.instance.getBattleLeftEnterTime();
         m_txtEnter1.text = _loc5_.toString() + "(GP次数+1)";
         var _loc3_:int = AwakeData.instance.getComplete();
         if(!_loc3_)
         {
            m_mcProgress.gotoAndStop(1);
         }
         else
         {
            m_mcProgress.gotoAndStop(_loc3_);
         }
         m_txtComp.text = _loc3_.toString() + "%";
         var _loc6_:Number = AwakeData.instance.getCompleteNum();
         m_spriteMask.graphics.clear();
         m_spriteMask.graphics.beginFill(4095);
         m_spriteMask.graphics.drawRect(_loc6_ * m_mcWeapon.width,-40,m_mcWeapon.width + 40,m_mcWeapon.height + 40);
         m_spriteMask.graphics.endFill();
      }
      
      private function onClickReMake(param1:MouseEvent) : void
      {
         AwakeSend.requestReMakeSunRu();
      }
      
      private function onClickgetReward(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onReward:* = function():void
         {
            AwakeSend.requestGetReward();
         };
         if(!CommonUtils.checkBagEnoughWithNum(0,1))
         {
            PromptControl.getInstance().autoDestroyText("背包中的格子不够，整理下再来哦");
            return;
         }
         NewStoryModule.getInstance().startStory(300261,onReward);
      }
      
      private function onOpen(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_btnOpen:
               Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
               break;
            case m_btnOpen1:
         }
         NewStoryModule.getInstance().startStory(300251);
         CacheData.getInstance().setCache("NEWSTORY",3);
      }
      
      private function onStoryOver(param1:NewStoryEvent) : void
      {
         updateView();
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
      }
      
      private function onClickEnter1(param1:MouseEvent) : void
      {
         var _loc2_:int = AwakeData.instance.getBattleLeftEnterTime();
         if(_loc2_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("你今天进入该副本次数太多了，明天再来吧");
            return;
         }
         AdventureMapContorl.getInstance().openToPass(225222);
         AwakeControll.instance.onClosePanle();
      }
   }
}

