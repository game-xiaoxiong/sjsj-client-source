package ui.mainUI.tigerTreasureBox.ui
{
   import control.TweenControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import ui.mainUI.tigerTreasureBox.tween.AvatarTween;
   import uiComponent.tip.F_itemTip;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class AvatarUI
   {
      
      private var m_mcAvatarVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_tipVec:Vector.<F_itemTip> = new Vector.<F_itemTip>();
      
      private var m_avatarIDArr:Array = [];
      
      private var m_content:MovieClip;
      
      private var m_curAvatarIndexArr:Array = [];
      
      private var m_resetBitmapVec:Vector.<ResetBitmap> = new Vector.<ResetBitmap>();
      
      private var m_mcIfSunce:MovieClip;
      
      public function AvatarUI(param1:MovieClip)
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc6_:F_itemTip = null;
         var _loc2_:SoulAvatarData = null;
         super();
         m_avatarIDArr = TigerMachineData.getInstance().avatarIDArr;
         m_content = param1;
         var _loc4_:Vector.<Point> = new Vector.<Point>();
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc3_ = m_content["fla_mcAvatar" + (_loc5_ + 1)] as MovieClip;
            _loc6_ = new F_itemTip(_loc3_);
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_avatarIDArr[_loc5_]);
            _loc6_.tipContent = _loc2_.name;
            m_mcAvatarVec.push(_loc3_);
            m_tipVec.push(_loc6_);
            m_resetBitmapVec.push(getResetBitmap(m_avatarIDArr[_loc5_]));
            m_mcAvatarVec[_loc5_].addChild(m_resetBitmapVec[_loc5_]);
            _loc5_++;
         }
         StarFlyAnimationMaker.g_avatarVec = m_mcAvatarVec;
         m_mcIfSunce = m_content["fla_mcIfSunce"] as MovieClip;
      }
      
      public function startRollAvatar() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AvatarTween = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new AvatarTween(m_mcAvatarVec[_loc2_],m_curAvatarIndexArr[_loc2_],_loc2_);
            m_tipVec[_loc2_].tipContent = "";
            if(_loc2_ == 2)
            {
               _loc1_.addEventListener("STOP",onStop);
            }
            TweenControl.getInstance().addTween(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onStop(param1:AnimationEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SoulAvatarData = null;
         TigerMachineModule.getInstance().showAnimation(m_curAvatarIndexArr);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_avatarIDArr[m_curAvatarIndexArr[_loc2_]]);
            m_tipVec[_loc2_].tipContent = _loc3_.name;
            _loc2_++;
         }
      }
      
      public function stopRollAvatar() : void
      {
      }
      
      public function initAvatar() : void
      {
      }
      
      public function getResetBitmap(param1:int) : ResetBitmap
      {
         return new ResetBitmap(DataSoulAvatarControl.getInstance().getSoulAvata(param1).battleAvatar);
      }
      
      public function updateAvatar() : void
      {
         randomAvatarIdVecByReward();
         startRollAvatar();
      }
      
      public function getTheRewardId() : int
      {
         return TigerMachineData.getInstance().m_currentLotteryData.m_rewardId;
      }
      
      public function randomAvatarIdVecByReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = getTheRewardId();
         switch(_loc1_ - 1)
         {
            case 0:
               _loc2_ = 1;
               break;
            case 1:
               _loc2_ = Math.round(Math.random() * 1) + 2;
               break;
            case 2:
               _loc2_ = Math.round(Math.random() * 5) + 4;
               break;
            case 3:
               _loc2_ = Math.round(Math.random()) + 10;
               break;
            case 4:
               _loc2_ = Math.round(Math.random() * 3) + 12;
         }
         switch(_loc2_ - 1)
         {
            case 0:
               m_curAvatarIndexArr = [0,0,0];
               break;
            case 1:
               m_curAvatarIndexArr = [0,0,1];
               break;
            case 2:
               m_curAvatarIndexArr = [0,0,2];
               break;
            case 3:
               m_curAvatarIndexArr = [0,1,2];
               break;
            case 4:
               m_curAvatarIndexArr = [0,2,1];
               break;
            case 5:
               m_curAvatarIndexArr = [1,0,2];
               break;
            case 6:
               m_curAvatarIndexArr = [1,2,0];
               break;
            case 7:
               m_curAvatarIndexArr = [2,1,0];
               break;
            case 8:
               m_curAvatarIndexArr = [2,0,1];
               break;
            case 9:
               m_curAvatarIndexArr = [1,1,1];
               break;
            case 10:
               m_curAvatarIndexArr = [2,2,2];
               break;
            case 11:
               m_curAvatarIndexArr = [1,2,1];
               break;
            case 12:
               m_curAvatarIndexArr = [1,1,2];
               break;
            case 13:
               m_curAvatarIndexArr = [2,2,1];
               break;
            case 14:
               m_curAvatarIndexArr = [2,1,2];
         }
      }
   }
}

