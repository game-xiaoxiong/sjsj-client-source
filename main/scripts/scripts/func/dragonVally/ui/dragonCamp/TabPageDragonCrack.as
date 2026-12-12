package func.dragonVally.ui.dragonCamp
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.dragonVally.DragonVallyModule;
   import func.rewardBubble.RewardBubbleControl;
   import ui.commonComponent.CommonCheckBox;
   import ui.commonComponent.CommonMouseZoom;
   import ui.prompt.PromptControl;
   import uiComponent.window.WindowPage;
   import utils.DisplayObjectUtils;
   
   public class TabPageDragonCrack extends WindowPage
   {
      
      private var m_skillGridVec:Vector.<DragonSkillSlotUI> = new Vector.<DragonSkillSlotUI>();
      
      private var m_txtDragonCountVec:Vector.<TextField> = new Vector.<TextField>();
      
      private var m_txtEggCount:TextField;
      
      private var m_btnIsOnce:CommonCheckBox;
      
      private var m_mcChuiziUIVec:Vector.<ChuiziUI> = new Vector.<ChuiziUI>();
      
      private var m_mcEgg:MovieClip;
      
      private var m_mcChuizi:MovieClip;
      
      private var m_mcBaoji:MovieClip;
      
      private var dragonName:Array = ["烈焰霸王龙","玄黄霸王龙","青迅荼毒龙","碧影荼毒龙"];
      
      private var m_dragonArr:Array;
      
      private var m_increaseCoin:int;
      
      public function TabPageDragonCrack(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_mcChuizi = Global.g_ResourcesManager.getResForDisObj("DragonTrain_Chuizi") as MovieClip;
         m_btnIsOnce = new CommonCheckBox(m_content["fla_checkBox"]);
         m_mcBaoji = m_content["fla_mcBaoji"];
         m_mcBaoji.stop();
         m_mcBaoji.visible = false;
         m_mcEgg = m_content["fla_mcEgg"];
         DisplayObjectUtils.stopMovieClip(m_mcEgg);
         m_txtEggCount = m_content["fla_txtEggCount"];
         new CommonMouseZoom(m_mcEgg,m_mcChuizi);
         m_mcEgg.addEventListener("mouseDown",onEggDown);
         m_mcEgg.addEventListener("mouseUp",onEggUp);
         var _loc1_:int = 1;
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_mcChuiziUIVec.push(new ChuiziUI(m_content["fla_mcChuizi" + _loc1_],_loc1_));
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_skillGridVec.push(new DragonSkillSlotUI(m_content["fla_gridSkill" + _loc1_],_loc1_));
            m_txtDragonCountVec.push(m_content["fla_txtDragonCount" + _loc1_]);
            _loc1_++;
         }
         resetEgg();
      }
      
      protected function onEggUp(param1:MouseEvent) : void
      {
         m_mcChuizi.gotoAndStop(m_mcChuizi.currentFrame - 1);
         if(DragonVallyModule.getInstance().checkCanCrack())
         {
            startEggCrackAnimation();
         }
      }
      
      private function startEggCrackAnimation() : void
      {
         updateEgg();
         m_mcChuizi.visible = false;
         m_mcEgg["fla_mcChuiziMove"].visible = true;
         m_mcEgg.removeEventListener("mouseUp",onEggUp);
         m_mcEgg.addEventListener("enterFrame",onEggEnterFrame);
         DisplayObjectUtils.playMovieClip(m_mcEgg);
         m_mcChuizi.gotoAndStop(m_mcChuizi.currentFrame - 1);
      }
      
      private function onEggDown(param1:MouseEvent) : void
      {
         m_mcChuizi.gotoAndStop(m_mcChuizi.currentFrame + 1);
      }
      
      protected function onEggEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame >= _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",onEggEnterFrame);
            m_mcEgg.visible = false;
            resetEgg();
         }
         else if(_loc2_.currentFrame == 45)
         {
            readyCrack();
         }
      }
      
      public function afterCrackSuccess(param1:Boolean, param2:Array, param3:int, param4:int) : void
      {
         if(param4 > 0)
         {
            m_mcBaoji.visible = true;
            m_mcBaoji.addEventListener("enterFrame",onBaojiFrame);
            m_mcBaoji.play();
            m_dragonArr = param2;
            m_increaseCoin = param3;
         }
         else
         {
            startJumpDragon(param2,param3);
         }
      }
      
      private function startJumpDragon(param1:Array, param2:int) : void
      {
         var _loc4_:Point = null;
         var _loc9_:Point = null;
         var _loc7_:int = 0;
         var _loc3_:Array = [[-50,-50],[-50,0],[50,-50],[50,50]];
         var _loc8_:int = m_mcEgg.localToGlobal(new Point(0,0)).x + 50;
         var _loc6_:int = m_mcEgg.localToGlobal(new Point(0,0)).y + 50;
         var _loc5_:Boolean = true;
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            if(int(param1[_loc7_]) != 0)
            {
               _loc5_ = false;
               PromptControl.getInstance().autoDestroyText("蹦出了 " + int(param1[_loc7_]) + " 只【" + dragonName[_loc7_] + "】幼崽");
               _loc4_ = new Point(_loc8_ + _loc3_[_loc7_][0],_loc6_ + _loc3_[_loc7_][1]);
               _loc9_ = (m_txtDragonCountVec[_loc7_] as TextField).localToGlobal(new Point(0,0));
               RewardBubbleControl.getInstance().addBitmapBubble("DragonTrain_LittleDragon" + (_loc7_ + 1),param1[_loc7_],_loc4_,_loc9_);
            }
            _loc7_++;
         }
         if(_loc5_)
         {
            PromptControl.getInstance().autoDestroyText("没有恐龙，只有一些不知道谁掉的铜币");
         }
         if(param2 != 0)
         {
            _loc4_ = new Point(_loc8_,_loc6_);
            RewardBubbleControl.getInstance().addBubble(1,param2,_loc4_);
         }
      }
      
      protected function onBaojiFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame >= _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",onBaojiFrame);
            _loc2_.visible = false;
            _loc2_.stop();
            startJumpDragon(m_dragonArr,m_increaseCoin);
         }
      }
      
      private function resetEgg() : void
      {
         m_mcEgg.visible = true;
         m_mcEgg["fla_mcChuiziMove"].visible = false;
         DisplayObjectUtils.stopAndResetMovieClip(m_mcEgg);
         m_mcChuizi.visible = true;
         m_mcEgg.addEventListener("mouseUp",onEggUp);
         updateEgg();
      }
      
      protected function readyCrack() : void
      {
         DragonVallyModule.getInstance().readyCrack(m_btnIsOnce.isSelected);
      }
      
      override public function addInit() : void
      {
         super.addInit();
      }
      
      override public function removeInit() : void
      {
         super.removeInit();
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         m_txtEggCount.text = DragonVallyModule.getInstance().getEggCount().toString();
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_txtDragonCountVec[_loc2_].text = DragonVallyModule.getInstance().getDragonCount(_loc2_).toString();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_mcChuiziUIVec[_loc2_].update();
            _loc2_++;
         }
         updateChuizi();
      }
      
      private function updateEgg() : void
      {
         if(DragonVallyModule.getInstance().getHammerCount(0) > 0)
         {
            m_mcEgg["fla_mcChuiziMove"]["fla_subChui"]["fla_mcGold"].visible = true;
            m_mcEgg["fla_mcChuiziMove"]["fla_subChui"]["fla_mcCopper"].visible = false;
            m_mcChuizi.gotoAndStop(3);
         }
         else
         {
            m_mcEgg["fla_mcChuiziMove"]["fla_subChui"]["fla_mcGold"].visible = false;
            m_mcEgg["fla_mcChuiziMove"]["fla_subChui"]["fla_mcCopper"].visible = true;
            m_mcChuizi.gotoAndStop(1);
         }
      }
      
      private function updateChuizi() : void
      {
         if(DragonVallyModule.getInstance().getHammerCount(0) > 0)
         {
            m_mcChuizi.gotoAndStop(3);
         }
         else
         {
            m_mcChuizi.gotoAndStop(1);
         }
      }
   }
}

