package data
{
   import flash.utils.ByteArray;
   
   public class ActionData
   {
      
      public var m_id:int;
      
      public var m_rid:int;
      
      public var m_suitId:int;
      
      public var m_fNum:int;
      
      public var m_width:int;
      
      public var m_x:int;
      
      public var m_y:int;
      
      public var m_dStiff:int;
      
      public var dJump:int;
      
      public var m_dSkill:int;
      
      public var m_dAttack:int;
      
      public var m_dRun:int;
      
      public var m_MSStiff:Array;
      
      public var m_wStiff:Array;
      
      public var m_dIval:Array;
      
      public var m_cName:String;
      
      public var m_obstacleW:int;
      
      public var m_obstacleH:int;
      
      public var m_isBlock:int;
      
      public var m_scaleX:int;
      
      public var m_height:int;
      
      public var isObstacle:int;
      
      public var m_nameH:int;
      
      public var m_isFlip:int;
      
      public var m_isVertical:int;
      
      public var m_startFrame:int = -1;
      
      public var m_filterColor:int = 0;
      
      public var m_delayEffect:int = 0;
      
      public var m_panelDir:int;
      
      public var totalTime:int = 0;
      
      public var xRange:int;
      
      public var yRange:int;
      
      public var checkKey:String;
      
      public var checkAnswer:String;
      
      public var itemName:String;
      
      private var m_waterProof:int = -1;
      
      private var m_clearBuffId:int = 0;
      
      private var m_noInterrupt:Boolean = false;
      
      public var changeAction:int;
      
      public function ActionData()
      {
         super();
      }
      
      public function get waterProof() : int
      {
         return this.m_waterProof;
      }
      
      public function set waterProof(param1:int) : void
      {
         this.m_waterProof = param1;
      }
      
      public function get clearBuffId() : int
      {
         return this.m_clearBuffId;
      }
      
      public function set clearBuffId(param1:int) : void
      {
         this.m_clearBuffId = param1;
      }
      
      public function get noInterrupt() : Boolean
      {
         return this.m_noInterrupt;
      }
      
      public function set noInterrupt(param1:Boolean) : void
      {
         this.m_noInterrupt = param1;
      }
      
      public function addHurtTime(param1:int) : void
      {
         var _loc2_:int = 0;
         if(Boolean(this.m_dIval))
         {
            _loc2_ = int(this.m_dIval.length);
            if(Boolean(this.m_dIval[_loc2_ - 1]))
            {
               this.m_dIval[_loc2_ - 1] += param1;
            }
         }
      }
      
      public function clone() : ActionData
      {
         var _loc1_:ActionData = new ActionData();
         _loc1_.m_id = this.m_id;
         _loc1_.m_rid = this.m_rid;
         _loc1_.m_fNum = this.m_fNum;
         _loc1_.m_width = this.m_width;
         _loc1_.m_x = this.m_x;
         _loc1_.m_y = this.m_y;
         _loc1_.m_dStiff = this.m_dStiff;
         _loc1_.dJump = this.dJump;
         _loc1_.m_dSkill = this.m_dSkill;
         _loc1_.m_wStiff = this.m_wStiff;
         _loc1_.m_MSStiff = this.m_MSStiff;
         _loc1_.m_dAttack = this.m_dAttack;
         _loc1_.m_dRun = this.m_dRun;
         _loc1_.waterProof = this.m_waterProof;
         _loc1_.clearBuffId = this.m_clearBuffId;
         _loc1_.noInterrupt = this.m_noInterrupt;
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(this.m_dIval);
         _loc2_.position = 0;
         _loc1_.m_dIval = _loc2_.readObject();
         _loc1_.m_cName = this.m_cName;
         _loc1_.m_obstacleW = this.m_obstacleW;
         _loc1_.m_obstacleH = this.m_obstacleH;
         _loc1_.m_height = this.m_height;
         _loc1_.isObstacle = this.isObstacle;
         _loc1_.m_nameH = this.m_nameH;
         _loc1_.m_suitId = this.m_suitId;
         _loc1_.m_isFlip = this.m_isFlip;
         _loc1_.m_isVertical = this.m_isVertical;
         _loc1_.m_startFrame = this.m_startFrame;
         _loc1_.m_filterColor = this.m_filterColor;
         _loc1_.m_panelDir = this.m_panelDir;
         _loc1_.totalTime = this.totalTime;
         _loc1_.checkKey = this.checkKey;
         _loc1_.checkAnswer = this.checkAnswer;
         _loc1_.m_scaleX = this.m_scaleX;
         _loc1_.changeAction = this.changeAction;
         return _loc1_;
      }
   }
}

