package func.kingdom.ui
{
   import control.room.RoomControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampControl;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import func.nation.UnitedNationsModule;
   import func.soulChangePanel.SoulChangePanelControl;
   import func.specialReward.SpecialRewardControl;
   import func.unifyTask.UnifyTaskModule;
   import module.StaticModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class KingdomButton
   {
      
      public static const KINGDOM_BTN_START:int = 0;
      
      public static const KINGDOM_BTN_FIGHT:int = 0;
      
      public static const KINGDOM_BTN_ATTACK:int = 1;
      
      public static const KINGDOM_BTN_FRIEND:int = 2;
      
      public static const KINGDOM_BTN_BAG:int = 3;
      
      public static const KINGDOM_BTN_SOUL:int = 4;
      
      public static const KINGDOM_BTN_MESSAGE:int = 5;
      
      public static const KINGDOM_BTN_HINT:int = 6;
      
      public static const KINGDOM_BTN_NATION:int = 7;
      
      public static const KINGDOM_BTN_GODCAMP:int = 8;
      
      public static const KINGDOM_BTN_END:int = 8;
      
      private static var m_buttonName:Array;
      
      private static var m_tipArr:Array;
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btn:F_button;
      
      private var m_tip:F_itemTip;
      
      private var m_isMy:Boolean;
      
      public function KingdomButton(param1:MovieClip, param2:int, param3:Boolean = true)
      {
         super();
         m_content = param1;
         m_isMy = param3;
         this.m_index = param2;
         m_tip = new F_itemTip(m_content);
         m_tip.tipContent = "";
         m_btn = new F_button(m_content["fla_btn"] as SimpleButton);
         m_btn.addEventListener("click",onClick);
         if(6 == param2 && m_content["fla_mcItemCount"])
         {
            (m_content["fla_mcItemCount"] as MovieClip).visible = false;
         }
         if(5 == param2 && m_content["fla_mcItemCount"])
         {
            (m_content["fla_mcItemCount"] as MovieClip).visible = true;
            (m_content["fla_mcItemCount"] as MovieClip).addEventListener("click",onClick);
            SpecialRewardControl.getInstance().pushMovieClip(m_content["fla_mcItemCount"],32);
         }
         if(param2 == 6)
         {
            m_btn.enabled = false;
         }
         if(param2 == 1)
         {
            m_content.visible = false;
            m_content.mouseChildren = false;
            m_content.mouseEnabled = false;
         }
      }
      
      public static function get BTN_NAME() : Array
      {
         if(!m_buttonName)
         {
            m_buttonName = [];
            m_buttonName[0] = "Fight";
            m_buttonName[1] = "Attack";
            m_buttonName[2] = "Friend";
            m_buttonName[3] = "Bag";
            m_buttonName[4] = "Soul";
            m_buttonName[5] = "Message";
            m_buttonName[6] = "Hint";
            m_buttonName[7] = "Nation";
            m_buttonName[8] = "GodCamp";
         }
         return m_buttonName;
      }
      
      private static function get TIP_ARR() : Array
      {
         if(!m_tipArr)
         {
            m_tipArr = [];
            m_tipArr[0] = "征战可以消耗肉块获得石料哦~";
            m_tipArr[1] = "攻城";
            m_tipArr[2] = "好友";
            m_tipArr[3] = "背包";
            m_tipArr[4] = "武魂";
            m_tipArr[5] = "消息";
            m_tipArr[6] = "神秘少女";
            m_tipArr[7] = "国会";
            m_tipArr[8] = "神军营";
         }
         return m_tipArr;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = null;
         switch(this.m_index)
         {
            case 0:
               if(RoomControl.getInstance().isInRoom)
               {
                  PromptControl.getInstance().autoDestroyText("房间内不能进行征战");
                  return;
               }
               _loc2_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
               if(_loc2_.ball.stagePayOver || Boolean(_loc2_.ball.veteranOver))
               {
                  PromptControl.getInstance().autoDestroyText("出战武魂已过期");
                  return;
               }
               KingdomAttackControl.getInstance().openMainPanel();
               break;
            case 1:
               break;
            case 2:
               SocialControl.getInstance().openOrCloseSocialPanel();
               break;
            case 3:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 4:
               SoulChangePanelControl.getInstance().openPanel();
               break;
            case 5:
               KingdomAttackControl.getInstance().openReportPanel();
               break;
            case 6:
               UnifyTaskModule.getInstance().showStoryDialog_DailyFromButton();
               break;
            case 7:
               UnitedNationsModule.getInstance().switchTab(1,2);
               break;
            case 8:
               GodCampControl.getInstance().openCurrentPanel();
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         switch(this.m_index)
         {
            case 0:
               if(UnifyTaskModule.getInstance().restRecoverCount > 0)
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "收复城池后开启";
               }
               else if(this.m_isMy)
               {
                  m_btn.enabled = true;
                  _loc1_ = KingdomAttackControl.getInstance().getAttackFood();
                  m_tip.tipContent = StringUtil.format("确保城墙耐久度大于40%\n本次征战需要消耗{0}肉块",_loc1_);
               }
               else
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "先回到自己城池才能进行征战";
               }
               break;
            case 1:
            case 5:
               m_tip.tipContent = "查看守城战报";
               break;
            case 2:
            case 3:
            case 4:
               if(UnifyTaskModule.getInstance().restRecoverCount > 0)
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "收复城池后开启";
               }
               else
               {
                  m_btn.enabled = true;
                  m_tip.tipContent = TIP_ARR[m_index];
               }
               break;
            case 6:
               if(UnifyTaskModule.getInstance().restRecoverCount > 0)
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "收复城池后开启";
               }
               else
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "女管家貂蝉踏上了寻回记忆的旅途";
               }
               break;
            case 7:
               if(UnifyTaskModule.getInstance().restRecoverCount > 0)
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "收复城池后开启";
               }
               else
               {
                  m_btn.enabled = true;
                  m_tip.tipContent = "国会";
               }
               break;
            case 8:
               if(UnifyTaskModule.getInstance().restRecoverCount > 0)
               {
                  m_btn.enabled = false;
                  m_tip.tipContent = "收复城池后开启";
                  break;
               }
               m_btn.enabled = true;
               m_tip.tipContent = "神军营";
         }
      }
   }
}

