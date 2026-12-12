package func.yuanxiao
{
   import control.RenderControl;
   import data.PlayerData;
   import flash.display.Sprite;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import render.role.Player4Story;
   
   public class YuanXiaoDrop extends Sprite
   {
      
      private var m_mcItem:Player4Story;
      
      private var m_bIsShow:Boolean;
      
      private var m_objDrop:Object;
      
      private var m_nSpeed:Number = 0;
      
      public function YuanXiaoDrop()
      {
         super();
      }
      
      public function addItem() : void
      {
         var _loc2_:PlayerData = null;
         if(m_mcItem != null && m_mcItem.parent)
         {
            removeItem();
         }
         var _loc3_:int = YuanXiaoData.getInstance().onRandomDropItem();
         if(_loc3_ == 0)
         {
            return;
         }
         m_objDrop = YuanXiaoData.getInstance().onGetDropInfoById(_loc3_);
         m_mcItem = YuanXiaoData.getInstance().onGetDropItemUI(int(m_objDrop.Resource));
         var _loc1_:Array = String(m_objDrop.Speed).split(/,/);
         if(_loc1_.length > 1)
         {
            m_nSpeed = Number(_loc1_[1]) + (int(_loc1_[0]) - int(_loc1_[1])) * Math.random();
         }
         else
         {
            m_nSpeed = Number(_loc1_[0]);
         }
         if(m_mcItem)
         {
            this.addChild(m_mcItem);
            _loc2_ = PlayerData(m_mcItem.data);
            if(_loc2_)
            {
               _loc2_.x = 100 + Math.random() * 700;
               _loc2_.y = -40;
            }
            RenderControl.getInstance().addItem(m_mcItem);
         }
         m_bIsShow = true;
      }
      
      public function updateItemPosition(param1:YuanXiaoPlayer, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!m_bIsShow)
         {
            return;
         }
         if(m_mcItem == null)
         {
            return;
         }
         var _loc3_:PlayerData = PlayerData(m_mcItem.data);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.y += m_nSpeed * param2 / 1000;
         if(m_mcItem.y > 720)
         {
            removeItem();
            return;
         }
         var _loc5_:Boolean = param1.getHitArea().hitTestPoint(_loc3_.x,_loc3_.y,true);
         if(_loc5_)
         {
            removeItem();
            if(m_objDrop == null)
            {
               return;
            }
            _loc7_ = int(m_objDrop.Type);
            if(_loc7_ == 1)
            {
               param1.playerIsBomb();
            }
            else
            {
               _loc4_ = int(m_objDrop.Score);
               RewardBubbleControl.getInstance().addNumber(_loc4_,new Point(this.x + _loc3_.x,this.y + _loc3_.y));
               _loc6_ = Math.random() * 10;
               if(_loc6_ > 4)
               {
                  YuanXiaoData.getInstance().iCurAddNum2 = YuanXiaoData.getInstance().iCurAddNum2 + _loc4_;
               }
               else
               {
                  YuanXiaoData.getInstance().iCurAddNum1 = YuanXiaoData.getInstance().iCurAddNum1 + _loc4_;
               }
            }
         }
      }
      
      public function removeItem() : void
      {
         if(m_mcItem == null)
         {
            return;
         }
         RenderControl.getInstance().removeItem(m_mcItem);
         if(m_mcItem.parent != null)
         {
            m_mcItem.parent.removeChild(m_mcItem);
         }
         YuanXiaoData.getInstance().gcDropItem(m_mcItem);
         m_mcItem = null;
         m_bIsShow = false;
      }
      
      public function isShow() : Boolean
      {
         return m_bIsShow;
      }
   }
}

