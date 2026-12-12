package boss
{
   import boss.spriter.Animation;
   import boss.spriter.Child;
   import boss.spriter.ChildReference;
   import boss.spriter.Folder;
   import boss.spriter.Mainline;
   import boss.spriter.MainlineChild;
   import boss.spriter.MainlineKey;
   import boss.spriter.Piece;
   import boss.spriter.Timeline;
   import boss.spriter.TimelineKey;
   
   public class SpriterSet
   {
      
      private const TIME_FACTOR:int = 1;
      
      public var entityList:Array;
      
      public var folders:Array;
      
      public var pieces:Array;
      
      private var m_mainlineChildren:Array;
      
      public function SpriterSet(param1:XML)
      {
         super();
         this.readXMLHolder(param1..folder);
         this.readXMLAnimation(param1..entity);
      }
      
      public function get xmlString() : String
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:String = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r\n" + "<spriter_data scml_version=\"1.0\" " + "generator=\"BrashMonkey Spriter\" " + "generator_version=\"b5\">\r\n";
         _loc1_ = 0;
         while(_loc1_ < this.folders.length)
         {
            _loc3_ += this.folders[_loc1_].xmlString;
            _loc1_++;
         }
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.entityList.length)
         {
            _loc5_ = this.entityList[_loc2_];
            if(_loc5_)
            {
               _loc3_ += "    <entity id=\"" + _loc4_ + "\" name=\"entity_" + _loc2_ + "\">\r\n";
               _loc4_++;
               _loc6_ = 0;
               _loc1_ = 0;
               while(_loc1_ < _loc5_.length)
               {
                  if(Boolean(_loc5_[_loc1_]))
                  {
                     _loc5_[_loc1_].id = _loc6_;
                     _loc6_++;
                     _loc3_ += _loc5_[_loc1_].xmlString;
                  }
                  _loc1_++;
               }
               _loc3_ += "    </entity>\n";
            }
            _loc2_++;
         }
         return _loc3_ + "</spriter_data>\r\n";
      }
      
      private function readXMLHolder(param1:XMLList) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:Folder = null;
         var _loc5_:XML = null;
         var _loc6_:Piece = null;
         this.pieces = [];
         this.folders = [];
         for each(_loc2_ in param1)
         {
            _loc3_ = int(_loc2_.@id);
            _loc4_ = new Folder();
            _loc4_.id = _loc3_;
            _loc4_.name = _loc2_.@name;
            _loc4_.pieces = new Vector.<Piece>();
            for each(_loc5_ in _loc2_..file)
            {
               _loc6_ = new Piece();
               _loc6_.folder = _loc3_;
               _loc6_.id = _loc5_.@id;
               _loc6_.name = _loc5_.@name;
               _loc6_.width = _loc5_.@width;
               _loc6_.height = _loc5_.@height;
               _loc6_.pivot_x = _loc5_.@pivot_x;
               _loc6_.pivot_y = _loc5_.@pivot_y;
               this.pieces[_loc6_.folderId] = _loc6_;
               _loc4_.pieces.push(_loc6_);
            }
            this.folders.push(_loc4_);
         }
      }
      
      private function readXMLAnimation(param1:XMLList) : void
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         var _loc4_:XML = null;
         var _loc5_:Animation = null;
         this.entityList = [];
         for each(_loc2_ in param1)
         {
            _loc3_ = [];
            for each(_loc4_ in _loc2_..animation)
            {
               _loc5_ = this.readOneAnimation(_loc4_);
               _loc3_.push(_loc5_);
            }
            _loc3_.sortOn("id",Array.NUMERIC);
            this.entityList.push(_loc3_);
         }
      }
      
      private function readOneAnimation(param1:XML) : Animation
      {
         var _loc2_:Animation = new Animation();
         _loc2_.id = param1.@id;
         _loc2_.name = String(param1.@name).replace("/","_");
         _loc2_.length = this.TIME_FACTOR * int(param1.@length);
         _loc2_.mainline = this.readMainLine(param1..mainline);
         _loc2_.timelineList = this.readTimeLine(param1..timeline);
         return _loc2_;
      }
      
      private function readMainLine(param1:XMLList) : Mainline
      {
         var _loc2_:Vector.<MainlineChild> = null;
         var _loc5_:XML = null;
         var _loc6_:Mainline = null;
         var _loc7_:MainlineKey = null;
         if(param1 == null || param1.length() < 1)
         {
            throw Error("Boss配置表出错");
         }
         var _loc3_:XML = param1[0];
         var _loc4_:Vector.<MainlineKey> = new Vector.<MainlineKey>();
         for each(_loc5_ in _loc3_..key)
         {
            _loc7_ = new MainlineKey();
            _loc7_.id = _loc5_.@id;
            _loc7_.time = this.TIME_FACTOR * int(_loc5_.@time);
            _loc7_.refs = this.readChildReference(_loc5_..object_ref);
            _loc7_.bones = this.readChildReference(_loc5_..bone_ref);
            if(_loc7_.id == 0)
            {
               _loc7_.children = this.readMainlineChild(_loc5_..object_ref);
            }
            _loc4_.push(_loc7_);
         }
         return new Mainline(_loc4_);
      }
      
      private function readMainlineChild(param1:XMLList) : Vector.<MainlineChild>
      {
         var _loc3_:XML = null;
         var _loc4_:MainlineChild = null;
         this.m_mainlineChildren = [];
         var _loc2_:Vector.<MainlineChild> = new Vector.<MainlineChild>();
         for each(_loc3_ in param1)
         {
            _loc4_ = new MainlineChild();
            _loc4_.x = _loc3_.@abs_x;
            _loc4_.y = Number(_loc3_.@abs_y);
            _loc4_.angle = _loc3_.@abs_angle;
            _loc4_.alpha = _loc3_.@abs_a;
            _loc4_.name = _loc3_.@name;
            _loc4_.piece = this.pieces[_loc3_.@folder + "_" + _loc3_.@file];
            _loc4_.pivotX = _loc3_.@abs_pivot_x == undefined ? 0 : Number(_loc3_.@abs_pivot_x);
            _loc4_.pivotY = _loc3_.@abs_pivot_y == undefined ? 1 : Number(_loc3_.@abs_pivot_y);
            _loc4_.pixelPivotX = _loc4_.piece.width * _loc4_.pivotX;
            _loc4_.pixelPivotY = _loc4_.piece.height * (1 - _loc4_.pivotY);
            _loc4_.scaleX = _loc3_.@abs_scale_x == undefined ? 1 : Number(_loc3_.@abs_scale_x);
            _loc4_.scaleY = _loc3_.@abs_scale_y == undefined ? 1 : Number(_loc3_.@abs_scale_y);
            _loc4_.alpha = _loc3_.@a == undefined ? 1 : Number(_loc3_.@a);
            _loc2_.push(_loc4_);
            this.m_mainlineChildren[int(_loc3_.@timeline)] = _loc4_;
         }
         return _loc2_;
      }
      
      private function readChildReference(param1:XMLList) : Vector.<ChildReference>
      {
         var _loc3_:XML = null;
         var _loc4_:ChildReference = null;
         var _loc2_:Vector.<ChildReference> = new Vector.<ChildReference>();
         for each(_loc3_ in param1)
         {
            _loc4_ = new ChildReference();
            _loc4_.id = _loc3_.@id;
            _loc4_.timeline = _loc3_.@timeline;
            _loc4_.key = _loc3_.@key;
            _loc4_.zIndex = _loc3_.@z_index == undefined ? 0 : int(_loc3_.@z_index);
            _loc4_.parent = _loc3_.@parent == undefined ? -1 : int(_loc3_.@parent);
            _loc2_.push(_loc4_);
         }
         return _loc2_;
      }
      
      private function readTimeLine(param1:XMLList) : Vector.<Timeline>
      {
         var _loc3_:Timeline = null;
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:Vector.<Timeline> = new Vector.<Timeline>();
         for each(_loc4_ in param1)
         {
            _loc5_ = int(_loc4_.@id);
            _loc6_ = _loc4_.@name;
            if(_loc4_.@object_type == "bone")
            {
               _loc3_ = new Timeline(_loc5_.toString(),_loc6_,this.readTimelineKeys(_loc4_..key,true),true);
            }
            else
            {
               _loc3_ = new Timeline(_loc5_.toString(),_loc6_,this.readTimelineKeys(_loc4_..key,false,this.m_mainlineChildren[_loc5_]),false);
            }
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      private function readTimelineKeys(param1:XMLList, param2:Boolean, param3:Child = null) : Vector.<TimelineKey>
      {
         var _loc5_:XML = null;
         var _loc6_:TimelineKey = null;
         var _loc7_:XML = null;
         var _loc8_:Child = null;
         var _loc4_:Vector.<TimelineKey> = new Vector.<TimelineKey>();
         for each(_loc5_ in param1)
         {
            _loc6_ = new TimelineKey();
            _loc6_.id = _loc5_.@id;
            _loc6_.time = this.TIME_FACTOR * int(_loc5_.@time);
            _loc6_.spin = _loc5_.@spin;
            if(param2)
            {
               _loc7_ = _loc5_..bone[0];
            }
            else
            {
               _loc7_ = _loc5_..object[0];
            }
            if(_loc7_)
            {
               _loc8_ = new Child();
               _loc8_.x = _loc7_.@x;
               _loc8_.y = Number(_loc7_.@y);
               _loc8_.angle = _loc7_.@angle;
               _loc8_.alpha = _loc7_.@a == undefined ? 1 : Number(_loc7_.@a);
               if(!param2)
               {
                  _loc8_.piece = this.pieces[_loc7_.@folder + "_" + _loc7_.@file];
                  if(Boolean(param3))
                  {
                     _loc8_.pivotX = _loc7_.@pivot_x == undefined ? param3.pivotX : Number(_loc7_.@pivot_x);
                     _loc8_.pivotY = _loc7_.@pivot_y == undefined ? param3.pivotY : Number(_loc7_.@pivot_y);
                  }
                  else
                  {
                     _loc8_.pivotX = _loc7_.@pivot_x == undefined ? 0 : Number(_loc7_.@pivot_x);
                     _loc8_.pivotY = _loc7_.@pivot_y == undefined ? 1 : Number(_loc7_.@pivot_y);
                  }
                  _loc8_.pixelPivotX = _loc8_.piece.width * _loc8_.pivotX;
                  _loc8_.pixelPivotY = _loc8_.piece.height * (1 - _loc8_.pivotY);
               }
               _loc8_.scaleX = _loc7_.@scale_x == undefined ? 1 : Number(_loc7_.@scale_x);
               _loc8_.scaleY = _loc7_.@scale_y == undefined ? 1 : Number(_loc7_.@scale_y);
               _loc6_.child = _loc8_;
               _loc4_.push(_loc6_);
            }
         }
         return _loc4_;
      }
   }
}

