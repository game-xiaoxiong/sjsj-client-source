package control.BiliBili
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.TimeManage;
   import control.room.RoomControl;
   import data.DataChatMsg;
   import data.PlayerData;
   import event.GameEvent;
   import flash.filters.DropShadowFilter;
   import utils.CommonUtils;
   import utils.Range;
   import utils.easing.TweenUtil;
   
   public class BiliBiliControl
   {
      
      private static var g_instance:BiliBiliControl;
      
      private static const m_colorArr:Array = [16777215,16776325,16776960,16747017,16711680,16713593,16711935,16711935,16711935,16711935,16711935,16711935];
      
      private static const m_textArr:Array = ["Orz","尼狗滚粗","这弹幕真心蛋疼","上面是山炮","右边是傻逼→_→","下面有两只狗","大家好，我是新人","今天躲猫猫是？","LOL换神将有100大乔的","哥屋恩——滚","大神就这水平？","MD，卡死了"];
      
      private static const m_nameArr:Array = ["劲多怪兽","没头脑","奥巴马","金三胖","罗三炮","哼哈二怪","得意地飘","得意地跑","得意地飞","没膝盖","没头发","没流海","劲多超人","嘟噜噜","肥嘟嘟","青BB","莎士比亚","咸蛋超人","牛穿疯","佐助","萨博"];
      
      private var m_poorBUI:Array;
      
      private var m_filter:DropShadowFilter;
      
      private var m_staticRange:Range;
      
      private var m_activeBuiVec:Vector.<BiliItemUI> = new Vector.<BiliItemUI>();
      
      private var m_readyBiliVec:Vector.<BiliItem> = new Vector.<BiliItem>();
      
      private var m_baseTime:Number = 10;
      
      private var m_isStarting:Boolean = false;
      
      public function BiliBiliControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_poorBUI = [];
         m_filter = new DropShadowFilter(3,45,0,0.8);
         m_staticRange = new Range(0,200);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      public static function getInstance() : BiliBiliControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new BiliBiliControl();
         return g_instance;
      }
      
      protected function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 13)
         {
            startBili();
         }
         else
         {
            endBili();
         }
      }
      
      private function getAvailableRange(param1:int) : Vector.<Range>
      {
         var _loc4_:int = 0;
         var _loc5_:BiliItemUI = null;
         var _loc2_:Range = null;
         var _loc3_:Vector.<Range> = new Vector.<Range>();
         _loc3_.push(m_staticRange);
         _loc4_ = 0;
         while(_loc4_ < m_activeBuiVec.length)
         {
            _loc5_ = m_activeBuiVec[_loc4_];
            if(_loc5_.x + _loc5_.width > 1000 && _loc5_.x < 1000)
            {
               _loc2_ = new Range(_loc5_.y - param1 + 10,_loc5_.y + _loc5_.height - 10);
               _loc3_ = CommonUtils.getBlockSet(_loc3_,_loc2_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function getRandomY(param1:int) : int
      {
         var _loc2_:Vector.<Range> = getAvailableRange(param1);
         return CommonUtils.getRandomInMultiRange(_loc2_);
      }
      
      private function playBili() : void
      {
         var _loc3_:BiliItem = null;
         var _loc1_:Number = NaN;
         if(m_readyBiliVec.length <= 0)
         {
            return;
         }
         _loc3_ = m_readyBiliVec[0];
         var _loc2_:BiliItemUI = getBiliItemUI();
         _loc2_.updateMsgItem(_loc3_);
         _loc2_.x = 1000;
         if(getAvailableRange(_loc2_.height).length > 0)
         {
            _loc2_.y = getRandomY(_loc2_.height);
            _loc1_ = m_baseTime + CommonUtils.getRandomInRange(-14,14) / 10;
            Global.g_SceneManager.addChildToScene(_loc2_,10);
            TweenUtil.tweenTo(_loc2_,_loc1_,{
               "x":0 - _loc2_.width,
               "onComplete":onBuiDisappear
            });
            m_readyBiliVec.splice(0,1);
            return;
         }
      }
      
      public function endBili() : void
      {
         TimeManage.getInstance().remove(playBili);
         m_isStarting = false;
      }
      
      public function startBili() : void
      {
         if(m_isStarting)
         {
            return;
         }
         m_isStarting = true;
         TimeManage.getInstance().add(200,playBili);
      }
      
      public function addBili(param1:BiliItem) : void
      {
         if(m_isStarting)
         {
            m_readyBiliVec.push(param1);
         }
      }
      
      private function checkCanAdd() : Boolean
      {
         if(RoomControl.getInstance().isShowAudience())
         {
            return true;
         }
         return false;
      }
      
      public function addPlayerBili(param1:PlayerData, param2:DataChatMsg) : void
      {
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc3_:uint = 0;
         var _loc5_:BiliItem = null;
         if(checkCanAdd() && param2 && param1)
         {
            _loc6_ = param1.name + ":" + param2.msgStr;
            _loc4_ = 25 + CommonUtils.getRandomInRange(-5,5);
            _loc3_ = uint(m_colorArr[param1.vipLevel]);
            _loc5_ = new BiliItem(_loc6_,_loc3_,_loc4_);
            _loc5_.chatMsg = param2;
            addBili(_loc5_);
         }
      }
      
      public function testBili() : void
      {
         startBili();
         TimeManage.getInstance().add(1000,testAddBili);
      }
      
      private function testAddBili() : void
      {
         var _loc1_:BiliItem = new BiliItem();
         var _loc2_:int = CommonUtils.getRandomInRange(0,6);
         _loc1_.color = m_colorArr[_loc2_];
         _loc1_.size = 25 + CommonUtils.getRandomInRange(-5,5);
         _loc1_.text = m_nameArr[CommonUtils.getRandomInRange(0,m_nameArr.length - 1)] + ":" + m_textArr[CommonUtils.getRandomInRange(0,m_textArr.length - 1)];
         addBili(_loc1_);
      }
      
      private function onBuiDisappear(param1:*) : void
      {
         var _loc2_:BiliItemUI = param1 as BiliItemUI;
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         recycleBiliItemUI(_loc2_);
      }
      
      private function getBiliItemUI() : BiliItemUI
      {
         var _loc1_:BiliItemUI = null;
         if(m_poorBUI.length > 0)
         {
            _loc1_ = m_poorBUI.pop() as BiliItemUI;
         }
         else
         {
            _loc1_ = new BiliItemUI();
         }
         m_activeBuiVec.push(_loc1_);
         _loc1_.mouseEnabled = false;
         return _loc1_;
      }
      
      private function recycleBiliItemUI(param1:BiliItemUI) : void
      {
         m_poorBUI.push(param1);
         var _loc2_:int = m_activeBuiVec.indexOf(param1);
         m_activeBuiVec.splice(_loc2_,1);
      }
   }
}

