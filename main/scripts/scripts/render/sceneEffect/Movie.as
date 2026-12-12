package render.sceneEffect
{
   import event.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   
   public class Movie extends Sprite
   {
      
      public static const ERROR_INDEX:int = -9999;
      
      private const PACKAGE_STR:String = "render.sceneEffect.Movie";
      
      private var m_XMLList:XMLList;
      
      private var m_Actionlist:Array;
      
      private var m_ActionReturnList:Array;
      
      private var m_shape:Shape;
      
      private var m_timerNum:int;
      
      private var m_frameInterval:Array;
      
      private var m_bStiff_List:Array;
      
      private var m_ActionNowID:int;
      
      private var m_frameNowIndex:int;
      
      private var m_patchX_List:Array;
      
      private var m_offsetX_list:Array;
      
      private var m_offsetY_list:Array;
      
      private var m_dir:int = 1;
      
      public function Movie()
      {
         super();
         addEventListener("removed",onRemoved);
      }
      
      public function get shape() : Shape
      {
         return m_shape;
      }
      
      public function Init(param1:XMLList, param2:Function) : void
      {
         var _loc7_:String = null;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         this.m_XMLList = param1;
         this.m_frameInterval = [];
         this.m_bStiff_List = [];
         this.m_Actionlist = [];
         this.m_ActionReturnList = [];
         this.m_patchX_List = [];
         this.m_offsetX_list = [];
         this.m_offsetY_list = [];
         this.m_shape = new Shape();
         this.m_shape.cacheAsBitmap = true;
         addChild(this.m_shape);
         if(!this.m_XMLList)
         {
            return;
         }
         var _loc5_:int = 0;
         while(_loc5_ < m_XMLList.length())
         {
            getError(_loc5_);
            if(!param2(m_XMLList[_loc5_].@cName))
            {
               return;
            }
            _loc7_ = String(this.m_XMLList[_loc5_].@cName);
            _loc4_ = int(this.m_XMLList[_loc5_].@id);
            m_Actionlist[_loc4_] = param2(_loc7_);
            m_ActionReturnList[_loc4_] = this.m_XMLList[_loc5_].@rID;
            m_patchX_List[_loc4_] = this.m_XMLList[_loc5_].@witdh;
            m_offsetX_list[_loc4_] = this.m_XMLList[_loc5_].@x;
            m_offsetY_list[_loc4_] = this.m_XMLList[_loc5_].@y;
            _loc3_ = String(this.m_XMLList[_loc5_].@dIval).split(",");
            m_frameInterval[_loc4_] = [];
            m_frameInterval[_loc4_][0] = 0;
            m_bStiff_List[_loc4_] = [];
            _loc6_ = 0;
            while(_loc6_ < m_XMLList[_loc5_].@fNum)
            {
               if(_loc3_.length > 1)
               {
                  m_frameInterval[_loc4_][_loc6_ + 1] = int(_loc3_[_loc6_]);
               }
               else
               {
                  m_frameInterval[_loc4_][_loc6_ + 1] = int(_loc3_[0]);
               }
               if(_loc6_ == 0)
               {
                  m_bStiff_List[_loc4_][0] = m_XMLList[0].@dStiff != 0;
               }
               if(m_XMLList[_loc5_].@dStiff == 0)
               {
                  this.m_bStiff_List[_loc4_][_loc6_ + 1] = false;
               }
               else if(_loc6_ >= int(m_XMLList[_loc5_].@dStiff) - 1)
               {
                  m_bStiff_List[_loc4_][_loc6_ + 1] = true;
               }
               else
               {
                  m_bStiff_List[_loc4_][_loc6_ + 1] = false;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         this.Action = -9999;
      }
      
      private function getError(param1:int) : void
      {
         if(this.m_XMLList[param1].@id == null || this.m_XMLList[param1].@cName == null || this.m_XMLList[param1].@witdh == null)
         {
         }
      }
      
      public function get Action() : int
      {
         return this.m_ActionNowID;
      }
      
      public function set Action(param1:int) : void
      {
         if(this.m_ActionNowID == param1)
         {
            return;
         }
         if(!this.m_Actionlist[param1])
         {
            this.m_ActionNowID = -9999;
            this.m_shape.graphics.clear();
            return;
         }
         this.m_ActionNowID = param1;
         this.m_frameNowIndex = 0;
         this.m_timerNum = 0;
      }
      
      public function get Dir() : Number
      {
         return this.m_dir;
      }
      
      public function set Dir(param1:Number) : void
      {
         if(this.m_dir == param1 || param1 == 0)
         {
            return;
         }
         this.m_dir = param1;
      }
      
      public function get frameIndex() : int
      {
         return this.m_frameNowIndex + 1;
      }
      
      public function get Stiff() : Boolean
      {
         if(this.m_ActionNowID == -9999)
         {
            return false;
         }
         return this.m_bStiff_List[this.m_ActionNowID][this.m_frameNowIndex];
      }
      
      public function render(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieEvent = null;
         if(this.Action <= 0)
         {
            return;
         }
         if(param1 * this.m_timerNum == this.m_frameInterval[this.m_ActionNowID][this.m_frameNowIndex])
         {
            this.m_frameNowIndex++;
            this.draw();
            if(this.m_frameNowIndex == this.m_frameInterval[this.m_ActionNowID].length)
            {
               if(this.m_ActionReturnList[this.m_ActionNowID] == 0)
               {
                  this.dispatchEvent(new MovieEvent("movieFinal",null,true));
                  return;
               }
               if(this.m_ActionReturnList[this.m_ActionNowID] < 0)
               {
                  this.dispatchEvent(new MovieEvent("movieFinal",null,true));
                  this.Action = this.m_ActionReturnList[this.m_ActionNowID];
                  return;
               }
               _loc2_ = this.Action;
               this.Action = this.m_ActionReturnList[this.m_ActionNowID];
               if(_loc2_ != this.m_ActionReturnList[this.m_ActionNowID])
               {
                  _loc3_ = new MovieEvent("movieAutoChange",this.m_ActionReturnList[this.m_ActionNowID]);
                  this.dispatchEvent(_loc3_);
                  this.Action = int(_loc3_.OverrideParam);
               }
               this.m_frameNowIndex = 0;
               this.m_timerNum = 0;
               return;
            }
            this.m_timerNum = 0;
            return;
         }
         this.m_timerNum++;
      }
      
      private function draw() : void
      {
         m_shape.graphics.clear();
         m_dir = 1;
         var _loc1_:Matrix = new Matrix();
         _loc1_.createBox(m_dir,1,0,-(m_frameNowIndex - 1) * m_patchX_List[m_ActionNowID],0);
         m_shape.graphics.beginBitmapFill(m_Actionlist[m_ActionNowID],_loc1_);
         m_shape.graphics.drawRect(0,0,m_patchX_List[m_ActionNowID],m_Actionlist[m_ActionNowID].height);
         m_shape.graphics.endFill();
         m_shape.x = m_dir * m_offsetX_list[m_ActionNowID] - m_patchX_List[m_ActionNowID] / 2;
         m_shape.y = m_offsetY_list[m_ActionNowID] - m_Actionlist[m_ActionNowID].height;
      }
      
      private function onRemoved(param1:Event) : void
      {
         m_XMLList = null;
         m_frameInterval = null;
         m_Actionlist = null;
         removeEventListener("removed",onRemoved);
      }
   }
}

