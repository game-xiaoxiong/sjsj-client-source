package func.changesoul
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.soul.SoulModel;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.MouseEvent;
   import newFunc.thousandTower.ThousandTowerControl;
   import uiComponent.ProgressBar.F_expBar;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.SWFUtils;
   
   public class ChangeSoulItem
   {
      
      private var m_PrepareSoul:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_HpBar:F_expBar;
      
      private var m_QuickKey:MovieClip;
      
      private var m_Chosen:MovieClip;
      
      private var m_mcUp:MovieClip;
      
      private var m_slotId:int;
      
      private var m_content:MovieClip;
      
      private var m_CoolDownShape:Shape;
      
      private var m_isCDFinished:Boolean;
      
      private var m_finishTime:int;
      
      private var m_cool:int;
      
      private var m_cdLeftTime:Number;
      
      public function ChangeSoulItem(param1:MovieClip, param2:int, param3:Boolean = true)
      {
         super();
         m_slotId = param2;
         m_soulAvatar = new ResetBitmap();
         m_PrepareSoul = param1["fla_mcPrepareSoul"] as MovieClip;
         m_PrepareSoul.addChild(m_soulAvatar);
         m_PrepareSoul.buttonMode = true;
         m_PrepareSoul.addEventListener("click",onClickSoul);
         m_Chosen = param1["fla_mcChosen"] as MovieClip;
         m_mcUp = param1["fla_mcUp"] as MovieClip;
         m_mcUp.visible = false;
         m_mcUp.mouseChildren = false;
         m_mcUp.mouseEnabled = false;
         var _loc4_:BitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_ChangeSoul_HP_Bar");
         m_HpBar = new F_expBar(_loc4_);
         SWFUtils.replaceDisplayObject(param1["fla_mcHpBar"],m_HpBar);
         m_QuickKey = param1["fla_mcQuickKey"] as MovieClip;
         m_QuickKey.gotoAndStop(param2);
         m_QuickKey.visible = param3;
         m_CoolDownShape = new Shape();
         m_PrepareSoul.addChildAt(m_CoolDownShape,1);
         m_isCDFinished = true;
         m_content = param1;
      }
      
      public function setGrey(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_content.filters = null;
         }
      }
      
      private function onClickSoul(param1:MouseEvent) : void
      {
         ChangeSoulControl.getInstance().tryChangeSoul(m_slotId);
      }
      
      public function setCurTime(param1:Number, param2:int) : void
      {
         if(m_cdLeftTime > 0)
         {
            m_cdLeftTime -= param2;
            if(m_cdLeftTime <= 0)
            {
               m_cdLeftTime = 0;
               cooldownFinished();
            }
            else
            {
               setCooldownShape(m_cdLeftTime,m_cool);
            }
         }
         else
         {
            cooldownFinished();
         }
      }
      
      private function cooldownFinished() : void
      {
         if(m_isCDFinished)
         {
            return;
         }
         m_isCDFinished = true;
         m_CoolDownShape.graphics.clear();
         m_PrepareSoul.filters = null;
      }
      
      private function setCooldownShape(param1:Number, param2:Number) : void
      {
         m_isCDFinished = false;
         m_CoolDownShape.graphics.clear();
         var _loc4_:Boolean = true;
         param1 /= 1000;
         if(param1 >= param2)
         {
            param1 = param2;
            _loc4_ = false;
         }
         var _loc3_:int = 36 * param1 / param2;
         m_CoolDownShape.graphics.beginFill(0,0.8);
         m_CoolDownShape.graphics.drawRect(0,0,36,_loc3_);
         m_CoolDownShape.graphics.endFill();
         if(_loc4_)
         {
            m_CoolDownShape.graphics.beginFill(16737792,1);
            m_CoolDownShape.graphics.drawRect(0,_loc3_ - 2,36,2);
            m_CoolDownShape.graphics.endFill();
         }
         if(param1 < 200 && param2 > 200)
         {
            ColorTool.whiteTarget(m_PrepareSoul);
         }
         else
         {
            m_PrepareSoul.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function setSoul(param1:String) : void
      {
         m_soulAvatar.getBitmapDataByStr(param1);
         if(param1 == "")
         {
            m_HpBar.visible = false;
         }
         else
         {
            m_HpBar.visible = true;
         }
         this.m_mcUp.visible = ThousandTowerControl.getInstance().checkSoulShowUp(m_slotId);
      }
      
      public function setHP(param1:int) : void
      {
         m_HpBar.nowValue = param1;
      }
      
      public function setFinishTime(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         if(m_finishTime < param1 || param1 == 0)
         {
            m_finishTime = param1;
            m_cool = param2;
            _loc3_ = DateManage.getInstance().getTime().time / 1000;
            if(param1 > _loc3_)
            {
               m_cdLeftTime = (param1 - _loc3_) * 1000;
               if(m_cdLeftTime <= 1000)
               {
                  m_cdLeftTime -= 200;
               }
            }
            else
            {
               m_cdLeftTime = 0;
            }
         }
      }
      
      public function setFinishLeftTime(param1:Number, param2:Number = 0) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:* = undefined;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:int = 0;
         if(param1 > 0)
         {
            _loc3_ = Number(DateManage.getInstance().getTime().time);
            _loc4_ = new Date().getTime();
            _loc3_ += _loc4_ % 1000;
            _loc6_ = Math.floor(_loc3_ / 1000000000) * 1000000000;
            _loc8_ = _loc6_ + param1;
            _loc7_ = _loc8_ - _loc3_ + 200;
            if(Math.floor(_loc8_ / 1000) > m_finishTime)
            {
               m_cdLeftTime = _loc7_;
               m_finishTime = Math.floor(_loc8_ / 1000);
            }
            if(m_cdLeftTime < 0)
            {
               m_cdLeftTime = 0;
            }
         }
         else
         {
            m_cdLeftTime = 0;
         }
         if(param2 > 0 && param2 < m_cdLeftTime)
         {
            m_cdLeftTime = param2;
         }
         if(m_cdLeftTime > 6000)
         {
            m_cool = 60;
         }
         else
         {
            m_cool = 5;
         }
      }
      
      public function checkInCD(param1:int) : Boolean
      {
         if(m_cdLeftTime > 0)
         {
            return false;
         }
         return true;
      }
      
      public function resetChosen() : void
      {
         if(SoulModel.getInstance().getCurSoulId() == m_slotId)
         {
            m_Chosen.visible = true;
         }
         else
         {
            m_Chosen.visible = false;
         }
      }
   }
}

