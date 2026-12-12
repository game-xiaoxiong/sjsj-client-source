package func.rewardBubble
{
   import cfg.Global;
   import control.DelayManage;
   import data.propData.WeaponGhostData;
   import flash.display.Bitmap;
   import flash.geom.Point;
   import ui.loading.FightLoadingControl;
   import uiComponent.movieClip.F_number;
   import utils.easing.TweenUtil;
   
   public class RewardBubbleControl
   {
      
      private static var m_instance:RewardBubbleControl;
      
      public function RewardBubbleControl()
      {
         super();
         if(m_instance)
         {
            throw new Error("RewardBubbleControl是单例");
         }
      }
      
      public static function getInstance() : RewardBubbleControl
      {
         if(m_instance == null)
         {
            m_instance = new RewardBubbleControl();
         }
         return m_instance;
      }
      
      public function addBubble(param1:int, param2:int, param3:Point = null, param4:int = 0, param5:Point = null, param6:Function = null, param7:int = 0, param8:Boolean = true) : void
      {
         if(!param3)
         {
            param3 = new Point(Global.g_Stage.mouseX,Global.g_Stage.mouseY);
         }
         var _loc9_:RewardBubbleItem = new RewardBubbleItem(param1,param2,param3,param4,param5,param6,param7,param8);
         _loc9_.start();
      }
      
      public function addBubbleOneByOne(param1:int, param2:int) : void
      {
         var _timeGap:int;
         var _itemId:int = param1;
         var _itemCount:int = param2;
         var addSubBubble:* = function():void
         {
            var _loc1_:int = 0;
            if(_itemCount > 0)
            {
               addBubble(_itemId,1,_point,1,null,null,0,false);
               _itemCount = _itemCount - 1;
               _loc1_ = 150;
               DelayManage.getInstance().doDelay(_loc1_,addSubBubble);
            }
         };
         var _point:Point = new Point(Global.g_Stage.mouseX,Global.g_Stage.mouseY);
         addSubBubble();
         _timeGap = 150;
         DelayManage.getInstance().doDelay(_timeGap,addSubBubble);
      }
      
      public function addWeaponGhostBubble(param1:WeaponGhostData, param2:Point, param3:int = 0, param4:Point = null, param5:Function = null, param6:int = 0) : void
      {
         var _loc7_:WeaponGhostBubbleItem = null;
         if(param1)
         {
            _loc7_ = new WeaponGhostBubbleItem(param1,param2,param4,param3,param5,param6);
            _loc7_.start();
         }
      }
      
      public function addNumber1(param1:int, param2:Point) : void
      {
         var _loc3_:F_number = new F_number(FightLoadingControl.GOLD_NUM_ARR,23,27);
         if(param1 < 0)
         {
            _loc3_.setString("-" + Math.abs(param1));
         }
         else if(param1 > 0)
         {
            _loc3_.setString("+" + Math.abs(param1));
         }
         var _loc4_:Bitmap = _loc3_ as Bitmap;
         _loc4_.x = param2.x;
         _loc4_.y = param2.y;
         Global.g_SceneManager.addChildToScene(_loc4_,10);
         _loc4_.visible = false;
         TweenUtil.tweenTo(_loc4_,0.8,{
            "y":_loc4_.y - 20,
            "onComplete":moveComplete,
            "alpha":0
         });
      }
      
      private function moveComplete(param1:*) : void
      {
         var _loc2_:Bitmap = param1 as Bitmap;
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
      }
      
      public function addBubbleByString(param1:String, param2:Point) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         if(!param1 || param1 == "")
         {
            return;
         }
         var _loc5_:Array = param1.split(";");
         for each(_loc3_ in _loc5_)
         {
            _loc4_ = _loc3_.split(",");
            this.addBubble(int(_loc4_[0]),int(_loc4_[1]),param2);
         }
      }
      
      public function addBubbleByArr(param1:Array, param2:Point, param3:int = 0) : void
      {
         var _loc4_:Array = null;
         for each(_loc4_ in param1)
         {
            this.addBubble(int(_loc4_[0]),int(_loc4_[1]),param2,param3);
         }
      }
      
      public function addBitmapBubble(param1:String, param2:int, param3:Point, param4:Point, param5:Function = null) : void
      {
         var _loc6_:BitmapBubbleItem = new BitmapBubbleItem(param1,param2,param3,param4);
         _loc6_.reachCallback = param5;
         _loc6_.start();
      }
      
      public function addNumber(param1:int, param2:Point) : void
      {
         var _loc3_:NumberMoveItem = new NumberMoveItem(param1,param2);
         _loc3_.start();
      }
   }
}

