package ui.chat.output
{
   import control.map.MapInteractiveControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import wx.component.VScrollBar;
   import wx.events.ScrollEvent;
   
   public final class ChatOutput extends Sprite
   {
      
      public static const _H:int = 98;
      
      public static const _W:int = 267;
      
      public static const _YOffset:int = 84;
      
      private var m_scrollBar:Array = [];
      
      private var m_infoLayer:Array = [];
      
      private var m_poistion:Array = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
      
      private var m_mask:Array = [];
      
      private var isLock:Array = [];
      
      private var m_lastY:Array = [];
      
      private var m_isUpdata:Array = [];
      
      private var m_chanID:int;
      
      private var m_stopMouseEvent:Boolean;
      
      private var m_cityClose:Boolean = false;
      
      private var m_teamClose:Boolean = false;
      
      private var m_lockTimer:Timer;
      
      public function ChatOutput()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         m_stopMouseEvent = false;
         m_chanID = 0;
         addEventListener("click",onMouseClickHandler);
         var _loc1_:int = 0;
         for each(_loc1_ in ChatControl.ALL_CHANNEL)
         {
            m_infoLayer[_loc1_] = new Sprite();
            m_infoLayer[_loc1_].x = 5;
            m_infoLayer[_loc1_].y = 84;
            m_infoLayer[_loc1_].visible = false;
            addChild(m_infoLayer[_loc1_]);
            m_infoLayer[_loc1_].addEventListener("mouseWheel",onMouseWheel);
            addMask(_loc1_,0,84 - 98,267 + 50,98);
            m_infoLayer[_loc1_].mask = m_mask[_loc1_];
            addChild(m_mask[_loc1_]);
         }
         m_infoLayer[m_chanID].visible = true;
         for each(_loc1_ in ChatControl.ALL_CHANNEL)
         {
            m_scrollBar[_loc1_] = new VScrollBar();
            m_scrollBar[_loc1_].setActualSize(10,98 + 4);
            if(GameData.g_isClassicMode)
            {
               m_scrollBar[_loc1_].move(267 - 10,-16);
            }
            else
            {
               m_scrollBar[_loc1_].move(267 + 3,-12);
            }
            m_scrollBar[_loc1_].minimum = 98;
            m_scrollBar[_loc1_].visible = false;
            m_scrollBar[_loc1_].addEventListener("scroll",onScrollHandler);
            addChild(m_scrollBar[_loc1_]);
         }
      }
      
      public function handlerMinOrMax(param1:int, param2:Boolean) : void
      {
         if(m_infoLayer[param1].height >= m_scrollBar[param1].minimum)
         {
            (m_scrollBar[param1] as VScrollBar).visible = param2;
         }
         if(param2)
         {
            (m_mask[param1] as Shape).height = 98;
            (m_mask[param1] as Shape).y = 1;
         }
         else
         {
            (m_mask[param1] as Shape).height = 32;
            (m_mask[param1] as Shape).y = 55;
         }
         showOrHideMsgItem(param1);
      }
      
      private function showOrHideMsgItem(param1:int) : void
      {
         var _loc2_:ChatMsgItem = null;
         var _loc6_:Array = null;
         var _loc3_:ChatMsgItem = null;
         var _loc5_:int = 0;
         var _loc7_:Array = [];
         _loc6_ = OutputRenderControl.getInstance().getMsgItemList(param1);
         var _loc4_:int = int(_loc6_.length);
         for each(_loc2_ in _loc6_)
         {
            if(_loc2_.isUser)
            {
               _loc7_.push(_loc2_);
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc5_];
            _loc3_.visible = !ChatControl.getInstance().isMin || _loc5_ >= _loc7_.length - 2;
            _loc5_++;
         }
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         if(!m_stopMouseEvent)
         {
            MapInteractiveControl.getInstance().onBackgroundDown(param1);
         }
         stopMouseEvent = false;
         ChatControl.getInstance().closeAllPopup();
         param1.stopPropagation();
      }
      
      public function addChatMsg(param1:DataChatMsg) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ChatMsgItem = null;
         if(param1.channelId > 4 && param1.channelId != 13 && param1.channelId != 12 && param1.channelId != 14)
         {
            param1.shareId = param1.channelId;
            param1.channelId = 0;
         }
         var _loc3_:ChatMsgItem = OutputRenderControl.getInstance().getMsgItem(param1.channelId,m_poistion[param1.channelId]);
         if(!_loc3_)
         {
            return;
         }
         if(_loc3_.isUser)
         {
            _loc4_ = 0;
            if(int(m_poistion[param1.channelId]) == 0)
            {
               _loc4_ = 30 - 1;
            }
            else
            {
               _loc4_ = m_poistion[param1.channelId] - 1;
            }
            _loc2_ = OutputRenderControl.getInstance().getMsgItem(param1.channelId,_loc4_);
            updataXY(_loc3_.height,param1.channelId);
            _loc3_.y = _loc2_.y + _loc2_.height;
         }
         else
         {
            _loc3_.y = m_infoLayer[param1.channelId].height;
            m_infoLayer[param1.channelId].addChild(_loc3_);
         }
         _loc3_.updataMsgData(param1);
         if(m_infoLayer[param1.channelId].height < m_scrollBar[param1.channelId].minimum)
         {
            m_infoLayer[param1.channelId].y -= _loc3_.height;
         }
         else
         {
            if(param1.channelId == m_chanID)
            {
               if(!ChatControl.getInstance().isMin)
               {
                  m_scrollBar[param1.channelId].visible = true;
               }
            }
            else
            {
               m_scrollBar[param1.channelId].visible = false;
            }
            if(param1.playerID == GameData.g_id)
            {
               isLock[param1.channelId] = false;
            }
            updataScrollBar(param1.channelId);
         }
         showOrHideMsgItem(param1.channelId);
         m_poistion[param1.channelId]++;
         if(m_poistion[param1.channelId] >= 30)
         {
            m_poistion[param1.channelId] = 0;
         }
         m_isUpdata[param1.channelId] = true;
         updataRender(100);
         if(param1.shareId > 4)
         {
            param1.channelId = param1.shareId;
         }
      }
      
      public function setOutChannel(param1:int) : void
      {
         if(m_chanID != param1)
         {
            resetLockTimer();
            isLock[m_chanID] = false;
         }
         m_chanID = param1;
         var _loc2_:int = 0;
         for each(_loc2_ in ChatControl.ALL_CHANNEL)
         {
            m_infoLayer[_loc2_].visible = false;
            m_scrollBar[_loc2_].visible = false;
         }
         m_infoLayer[param1].visible = true;
         if(m_infoLayer[m_chanID].height >= m_scrollBar[m_chanID].minimum)
         {
            if(!ChatControl.getInstance().isMin)
            {
               m_scrollBar[m_chanID].visible = true;
            }
         }
         else
         {
            m_scrollBar[m_chanID].visible = false;
         }
      }
      
      public function addSysTipMsg(param1:String, param2:int, param3:Array = null) : void
      {
         var _loc6_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:DataChatMsg = new DataChatMsg();
         _loc5_.channelId = m_chanID;
         _loc5_.shareId = 11;
         _loc5_.msgStr = param1;
         if(param3)
         {
            _loc6_ = 0;
            while(_loc6_ < param3.length)
            {
               _loc4_ = param3[_loc6_];
               _loc5_.goodsArr[_loc4_.itemId + "" + _loc4_.instanceID1 + "" + _loc4_.instanceID2] = _loc4_;
               _loc6_++;
            }
         }
         addChatMsg(_loc5_);
      }
      
      private function updataRender(param1:int = 1000) : void
      {
         if(!m_isUpdata[m_chanID] && m_lastY[m_chanID] == m_infoLayer[m_chanID].y)
         {
            return;
         }
         m_isUpdata[m_chanID] = false;
         m_lastY[m_chanID] = m_infoLayer[m_chanID].y;
         OutputRenderControl.getInstance().setDelay(m_lastY[m_chanID],param1);
      }
      
      private function updataScrollBar(param1:int) : void
      {
         m_scrollBar[param1].maximum = m_infoLayer[param1].height;
         if(!isLock[param1])
         {
            m_scrollBar[param1].value = m_scrollBar[param1].maximum;
            m_infoLayer[param1].y = 84 - m_infoLayer[param1].height * m_scrollBar[param1].value / m_scrollBar[param1].maximum;
         }
         else if(m_infoLayer[param1].y > 0)
         {
            m_scrollBar[param1].value = m_scrollBar[param1].minimum;
            m_infoLayer[param1].y = 0;
         }
      }
      
      private function updataXY(param1:Number, param2:int) : void
      {
         var _loc3_:ChatMsgItem = null;
         var _loc5_:Array = null;
         if(param1 == 0)
         {
            return;
         }
         if(isLock[param2])
         {
            m_infoLayer[param2].y += param1;
         }
         _loc5_ = OutputRenderControl.getInstance().getMsgItemList(param2);
         var _loc4_:int = 0;
         for each(_loc3_ in _loc5_)
         {
            if(_loc3_.isUser)
            {
               _loc3_.y -= param1;
            }
            if(_loc4_ >= 2)
            {
               _loc3_.visible = false;
            }
            else
            {
               _loc3_.visible = true;
            }
            if(ChatControl.getInstance().isMin)
            {
               _loc4_++;
            }
         }
      }
      
      private function setLock(param1:int) : void
      {
         if(m_scrollBar[param1].maximum == m_scrollBar[param1].value)
         {
            isLock[param1] = false;
         }
         else
         {
            isLock[param1] = true;
            startLockTimer();
         }
      }
      
      private function startLockTimer() : void
      {
         if(!m_lockTimer)
         {
            m_lockTimer = new Timer(20000,1);
         }
         m_lockTimer.addEventListener("timerComplete",onLockTimerComplete);
         m_lockTimer.reset();
         m_lockTimer.start();
      }
      
      private function onLockTimerComplete(param1:TimerEvent) : void
      {
         if(m_lockTimer)
         {
            resetLockTimer();
            isLock[m_chanID] = false;
         }
      }
      
      private function resetLockTimer() : void
      {
         if(m_lockTimer)
         {
            m_lockTimer.removeEventListener("timerComplete",onLockTimerComplete);
            m_lockTimer.reset();
            m_lockTimer.stop();
         }
      }
      
      public function clear() : void
      {
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         if(m_scrollBar[m_chanID].visible == false)
         {
            return;
         }
         m_infoLayer[m_chanID].y += 5 * param1.delta;
         if(m_infoLayer[m_chanID].y > 84 - 98)
         {
            m_infoLayer[m_chanID].y = 84 - 98;
         }
         else if(m_infoLayer[m_chanID].y + m_infoLayer[m_chanID].height < 84)
         {
            m_infoLayer[m_chanID].y = 84 - m_infoLayer[m_chanID].height;
         }
         m_scrollBar[m_chanID].value = (84 - m_infoLayer[m_chanID].y) / m_infoLayer[m_chanID].height * m_scrollBar[m_chanID].maximum;
         setLock(m_chanID);
         updataRender();
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         m_stopMouseEvent = true;
         setLock(m_chanID);
         m_infoLayer[m_chanID].y = 84 - m_infoLayer[m_chanID].height * m_scrollBar[m_chanID].value / m_scrollBar[m_chanID].maximum;
         updataRender();
      }
      
      public function set stopMouseEvent(param1:Boolean) : void
      {
         m_stopMouseEvent = param1;
      }
      
      public function get stopMouseEvent() : Boolean
      {
         return m_stopMouseEvent;
      }
      
      private function addMask(param1:uint, param2:Number, param3:Number, param4:Number, param5:Number) : void
      {
         var _loc6_:Shape = new Shape();
         m_mask[param1] = _loc6_;
         setMask(param1,param2,param3,param4,param5);
      }
      
      private function setMask(param1:uint, param2:Number, param3:Number, param4:Number, param5:Number) : void
      {
         var _loc6_:Shape = null;
         if(m_mask[param1] is Shape)
         {
            _loc6_ = m_mask[param1] as Shape;
            _loc6_.graphics.clear();
            _loc6_.graphics.beginFill(0);
            _loc6_.graphics.lineStyle(0,0);
            _loc6_.graphics.drawRect(param2,param3,param4,param5);
            _loc6_.graphics.endFill();
         }
      }
      
      public function setOutputVisible(param1:Boolean) : void
      {
         (m_infoLayer[m_chanID] as Sprite).visible = param1;
         if(m_infoLayer[m_chanID].height >= m_scrollBar[m_chanID].minimum)
         {
            if(!ChatControl.getInstance().isMin)
            {
               m_scrollBar[m_chanID].visible = param1;
            }
         }
         ChatControl.getInstance().setChoseBoxVisible(param1);
      }
      
      public function onSwitchToInstance() : void
      {
         setOutputVisible(false);
      }
      
      public function onSwitchToCity() : void
      {
         if(m_chanID == 3)
         {
            ChatControl.getInstance().systemSetChannel(0);
         }
         if(m_cityClose)
         {
            setOutputVisible(false);
         }
         else
         {
            setOutputVisible(true);
         }
      }
   }
}

