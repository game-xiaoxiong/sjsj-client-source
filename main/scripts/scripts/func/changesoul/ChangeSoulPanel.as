package func.changesoul
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import utils.DateManage;
   
   public class ChangeSoulPanel extends Sprite implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_soulList:Vector.<ChangeSoulItem>;
      
      private var m_curTime:Number;
      
      private var m_deltaTime:Number;
      
      private var m_txtOpenSoulSkill:TextField;
      
      public function ChangeSoulPanel()
      {
         super();
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_ChangeSoul_MC") as MovieClip;
         this.addChild(m_content);
         m_soulList = new Vector.<ChangeSoulItem>();
         m_soulList.length = 5;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_soulList[_loc1_] = new ChangeSoulItem(m_content["fla_mcSoulItem" + _loc1_],_loc1_);
            _loc1_++;
         }
         m_txtOpenSoulSkill = m_content["fla_txtOpenSoulSkillPanel"];
         m_txtOpenSoulSkill.visible = false;
      }
      
      public function setSoul(param1:int, param2:String = "") : void
      {
         m_soulList[param1].setSoul(param2);
      }
      
      public function isCooledDown(param1:int) : Boolean
      {
         return m_soulList[param1].checkInCD(m_curTime);
      }
      
      public function updateHpBar(param1:int, param2:int) : void
      {
         m_soulList[param1].setHP(param2);
      }
      
      public function setFinishTime(param1:int, param2:int, param3:int = 5) : void
      {
         m_soulList[param1].setFinishTime(param2,param3);
      }
      
      public function setFinishLeftTime(param1:int, param2:int, param3:int = 0) : void
      {
         m_soulList[param1].setFinishLeftTime(param2,param3);
      }
      
      public function chooseSoulAsCurrent(param1:int, param2:int = 0) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_soulList[_loc3_].resetChosen();
            _loc3_++;
         }
      }
      
      public function setEnable(param1:Boolean) : void
      {
         this.visible = param1;
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = int(GameData.me.slotID);
         if(_loc5_ >= 1 && _loc5_ <= 4)
         {
            _loc6_ = GameData.me.HP * 100 / GameData.me.maxHP;
            m_soulList[_loc5_].setHP(_loc6_);
         }
         var _loc2_:Number = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ == m_curTime)
         {
            m_deltaTime += param1 / 1000;
            _loc2_ = m_curTime + m_deltaTime;
         }
         else
         {
            m_deltaTime = 0;
            m_curTime = _loc2_;
         }
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            m_soulList[_loc4_].setCurTime(_loc2_,param1);
            _loc4_++;
         }
         m_txtOpenSoulSkill.visible = ChangeSoulControl.getInstance().isQuicklyOpen == 1;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

