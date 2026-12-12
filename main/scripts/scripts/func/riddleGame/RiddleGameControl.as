package func.riddleGame
{
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.lantern.protocal.LanternSend;
   import func.riddleGame.ui.RiceBullet;
   import func.riddleGame.ui.RiddleFish;
   import func.riddleGame.ui.RiddleGamePanel;
   import func.riddleGame.ui.RiddleSuccessPanel;
   import ui.activity.PromptMsgCanCallBack;
   import utils.HashMap;
   
   public class RiddleGameControl
   {
      
      private static var g_instance:RiddleGameControl;
      
      private var m_riddleTime:int;
      
      private var m_gamePanel:RiddleGamePanel;
      
      private var m_bulletArr:Array = [];
      
      private var s_SpriteList:HashMap = new HashMap();
      
      private var m_riddleSuccessPanel:RiddleSuccessPanel;
      
      private var m_parentSprite:DisplayObjectContainer;
      
      private var m_isTooth:Boolean = false;
      
      public function RiddleGameControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("单例");
         }
         m_gamePanel = new RiddleGamePanel();
         m_riddleSuccessPanel = new RiddleSuccessPanel();
      }
      
      public static function getInstance() : RiddleGameControl
      {
         if(!g_instance)
         {
            g_instance = new RiddleGameControl();
         }
         return g_instance;
      }
      
      public function get riddleTime() : int
      {
         return m_riddleTime;
      }
      
      public function get isTooth() : Boolean
      {
         return m_isTooth;
      }
      
      public function openSharkPanel(param1:int, param2:int) : void
      {
         m_gamePanel.showSharkPanel(param1,param2);
      }
      
      public function killBulletFromArr(param1:RiceBullet) : void
      {
         var _loc2_:int = m_bulletArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            m_bulletArr.splice(_loc2_,1);
         }
      }
      
      public function addBulletToArr(param1:RiceBullet) : void
      {
         m_bulletArr.push(param1);
      }
      
      public function get bulletArr() : Array
      {
         return m_bulletArr;
      }
      
      public function receiveRiddleTime(param1:int) : void
      {
         m_riddleTime = param1;
         m_riddleSuccessPanel.readyToUpdateWhenMainData();
      }
      
      public function requestRiddleReward() : void
      {
         LanternSend.requestRiddleReward();
      }
      
      public function openRiddleGamePanel() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_riddleTime < 1)
         {
            _loc2_ = "元宵灯会出现了一艘神秘的战鬼船只\n利用你的聪明才智破解战鬼船谜题吧";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "确认";
            _loc1_.tipContent = "按方向键移动船只";
            PromptWindowControl.getInstance().prompt(_loc1_);
            m_gamePanel.show();
         }
         else
         {
            m_gamePanel.show();
            m_riddleSuccessPanel.show();
         }
      }
      
      public function pushFishSprite(param1:Object) : void
      {
         if(s_SpriteList.containsKey(param1.name))
         {
            return;
         }
         s_SpriteList.put(param1.name,param1);
      }
      
      public function getFishArr() : Array
      {
         return s_SpriteList.values();
      }
      
      public function popFishSprite(param1:Object) : void
      {
         if(!s_SpriteList.containsKey(param1.name))
         {
            return;
         }
         s_SpriteList.remove(param1.name);
      }
      
      public function startSortFishSprite(param1:DisplayObjectContainer) : void
      {
         m_parentSprite = param1;
         TimeManage.getInstance().add(500,updateFishParentSprite);
      }
      
      public function stopSortFishSprite() : void
      {
         TimeManage.getInstance().remove(updateFishParentSprite);
      }
      
      private function updateFishParentSprite() : void
      {
         var _loc1_:int = 0;
         var _loc3_:* = undefined;
         var _loc2_:Array = s_SpriteList.values();
         if(_loc2_.length <= 1)
         {
            return;
         }
         _loc2_.sortOn("y",0x10 | 2);
         _loc1_ = _loc2_.length - 1;
         while(_loc1_ >= 0)
         {
            _loc3_ = _loc2_[_loc1_];
            if(_loc3_ is RiceBullet || _loc3_ is RiddleFish)
            {
               _loc3_ = _loc3_.content;
            }
            if(_loc3_ && m_parentSprite.contains(_loc3_))
            {
               m_parentSprite.addChild(_loc3_);
            }
            _loc1_--;
         }
      }
      
      public function showBubble(param1:MovieClip, param2:String) : void
      {
         var _loc3_:TextField = param1[""];
      }
      
      public function openSuccessPanel() : void
      {
         m_riddleSuccessPanel.show();
      }
      
      public function checkHitFish(param1:MovieClip) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:RiceBullet = null;
         var _loc3_:Array = m_bulletArr;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc2_] as RiceBullet;
            if(_loc4_.canHit)
            {
               if(param1.hitTestObject(_loc4_.mcBall))
               {
                  _loc3_[_loc2_].content.alpha = 0;
                  _loc3_.splice(_loc2_,1);
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      public function turnOnTooth() : void
      {
         var _loc2_:String = "\"让鲨鱼的金牙飞一会儿！\"";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"获得了【坚固的金牙】",3);
         _loc1_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc1_);
         m_isTooth = true;
         m_gamePanel.walkShip();
      }
      
      public function receiveRiddleReward(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:PropBaseData = null;
         if(param1 == 0)
         {
            _loc4_ = "获得了一个很重要的情报，奖励以下物品";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            _loc3_ = GameData.g_propList.getProp(30138);
            _loc3_.curHeapNum = 50;
            _loc2_.pustProp(_loc3_);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         m_riddleSuccessPanel.readyToUpdateWhenMainData();
      }
      
      public function closeGamePanel() : void
      {
         m_gamePanel.hide();
      }
      
      public function addFish(param1:int) : void
      {
         m_gamePanel.addFish(param1);
      }
   }
}

