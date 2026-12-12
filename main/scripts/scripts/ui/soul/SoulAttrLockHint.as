package ui.soul
{
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.godvalley.GodValleyController;
   import net.protocol.soul.Send;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGridGod;
   import uiComponent.text.F_label;
   
   public class SoulAttrLockHint
   {
      
      public static const LOCK_SOULFORCE:int = 1;
      
      public static const LOCK_ORBMENT:int = 2;
      
      public static const LOCK_WEAPONGHOST_LOWLEVEL:int = 3;
      
      public static const LOCK_WEAPONGHOST_NOTOPEN:int = 4;
      
      private var m_content:MovieClip;
      
      private var m_type:int;
      
      private var m_txtWarning:F_label;
      
      private var m_txtHint:F_label;
      
      private var m_gridArr:Array;
      
      private var m_btnLink:F_button;
      
      private var m_mcLink:MovieClip;
      
      private var m_btn:F_button;
      
      private var m_btnUnlock:SimpleButton;
      
      public function SoulAttrLockHint(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_content.visible = false;
         m_mcLink = m_content["fla_mcCatchLink"] as MovieClip;
         m_gridArr = [];
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_gridArr.push(new F_absGridGod(m_mcLink["fla_mc_soulSlot_" + _loc2_]));
            _loc2_++;
         }
         m_txtWarning = new F_label(m_content["fla_txtWarning"] as TextField);
         m_txtHint = new F_label(m_content["fla_txtHint"] as TextField);
         m_btnLink = new F_button(m_mcLink["fla_btnLink"] as SimpleButton);
         m_btnLink.addEventListener("click",onLink);
         m_btnUnlock = m_content["fla_btnUnlock"];
         m_btnUnlock.addEventListener("click",onUnlockClick);
      }
      
      private function onUnlockClick(param1:MouseEvent) : void
      {
         if(SoulModel.getInstance().curShowSoul.ball.soulBallLv >= 30)
         {
            Send.sendSoulExtendAbility(SoulModel.getInstance().curShowSoul.slotId);
         }
      }
      
      private function onLink(param1:MouseEvent) : void
      {
         SoulControl.getInstance().closePanel();
         GodValleyController.instance.onOpenGodValley();
      }
      
      public function showHint(param1:int) : void
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:CatchGodData = null;
         if(m_type == param1)
         {
            return;
         }
         m_type = param1;
         if(m_type == 0)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_btnUnlock.visible = false;
         if(m_type == 4)
         {
            m_mcLink.visible = true;
            _loc5_ = GodCatchControl.instance.getTodayFreeSoulId();
            for each(var _loc4_:int in _loc5_)
            {
               if(_loc3_ >= 2)
               {
                  break;
               }
               _loc2_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc4_);
               (m_gridArr[_loc3_] as F_absGridGod).update(_loc2_,_loc2_.GodName);
               (m_gridArr[_loc3_] as F_absGridGod).visible = true;
               _loc3_++;
            }
            m_btnLink.visible = true;
         }
         else
         {
            m_mcLink.visible = false;
         }
         switch(m_type - 1)
         {
            case 0:
               if(SoulModel.getInstance().curShowSoul.ball.soulBallLv >= 30)
               {
                  m_txtWarning.htmlText = "点击下方按钮进行魂力解放";
                  m_btnUnlock.visible = true;
               }
               else
               {
                  m_txtWarning.htmlText = "当前武魂没有达到<font color=\'#ff0000\'>30</font>级，无法进行魂解能力提升";
               }
               m_txtHint.htmlText = "温馨提示：<br>武魂达到30级可点击下方<font color=\'#ff0000\'>前往解锁</font>按钮，找到水镜选择进行魂力解决<br>武魂达到60级可进行二段魂力解放。";
               break;
            case 1:
               m_txtWarning.htmlText = "最高武魂等级没有达到<font color=\'#ff0000\'>40</font>级，无法进行星魂能力提升。";
               m_txtHint.htmlText = "温馨提示：<br>星魂会增加一个技能，为小武将的战斗带来更大的乐趣。<br>前往战魂殿或远航副本可快速提升武魂等级。";
               break;
            case 2:
               m_txtWarning.htmlText = "当前武魂没有达到<font color=\'#ff0000\'>50</font>级，无法进行神器能力提升。";
               m_txtHint.htmlText = "温馨提示：<br>部分武魂拥有强大的天命神器，拥有神器的武魂能力会获得明显的提升。";
               break;
            case 3:
               m_txtWarning.htmlText = "武魂神器尚未发现。";
               m_txtHint.htmlText = "温馨提示：<br>已发现神器的武魂才有此能力。";
         }
      }
      
      public function get showType() : int
      {
         return m_type;
      }
   }
}

