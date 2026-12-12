package func.hell.hellDoor.ui
{
   import cfg.Global;
   import control.conquer.ConquerControl;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hell.hellDoor.HellDoorControl;
   import func.hell.hellDoor.data.HellDoorData;
   import ui.commonComponent.CommonWindow;
   
   public class HellDoorBloodPanel extends CommonWindow
   {
      
      private static const POS_ARR:Array = [{
         "x":60.35,
         "y":120.5
      },{
         "x":112.85,
         "y":253
      },{
         "x":283,
         "y":307.45
      },{
         "x":475.85,
         "y":248.5
      },{
         "x":470,
         "y":81.65
      }];
      
      private var m_animationArr:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_mcAnimation:MovieClip;
      
      private var m_btnGetBlood:SimpleButton;
      
      private var m_funcData:HellDoorData;
      
      private var m_animationFlag:Array = [false,false,false,false,false];
      
      private var m_lastMonLength:int = 0;
      
      public function HellDoorBloodPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         super.abs_initChildrenName();
         m_funcData = HellDoorControl.getInstance().funcData;
         m_btnGetBlood = m_mainView["fla_btnKillMonster"];
         m_btnGetBlood.addEventListener("click",onMouseClick);
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc3_ = m_mainView["fla_mcKilled" + _loc2_];
            _loc3_.gotoAndStop(1);
            _loc3_.visible = false;
            m_animationArr.push(_loc3_);
            m_mainView.addChild(_loc3_);
            _loc2_++;
         }
         var _loc1_:MovieClip = m_mainView["fla_mcSword"];
         pushMovingObject(_loc1_);
         _loc1_.addEventListener("click",onMouseClick);
      }
      
      private function playAnimation(param1:int) : void
      {
         m_animationArr[param1].visible = true;
         (m_animationArr[param1] as MovieClip).gotoAndPlay(1);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.hide();
         ConquerControl.getInstance().openPanel(false,true,3);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      protected function exitToWorld(param1:GameEvent) : void
      {
         HellDoorControl.getInstance().clickKingdomStuff();
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellDoor";
         mainViewClass = "HellDoor_Blood_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         _loc2_ = 0;
         while(_loc2_ < m_funcData.mon_ed.length)
         {
            _loc1_ = int(m_funcData.mon_ed[_loc2_]);
            if(m_animationFlag[_loc1_] == false)
            {
               m_animationFlag[_loc1_] = true;
               playAnimation(_loc1_);
            }
            _loc2_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

