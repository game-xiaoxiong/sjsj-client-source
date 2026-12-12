package uiComponent.movieClip
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class F_hitArea
   {
      
      private var m_content:MovieClip;
      
      private var m_sprite:Sprite;
      
      public function F_hitArea(param1:MovieClip)
      {
         super();
         if(!param1)
         {
            throw new Error("给定的元件不存在");
         }
         if(!param1.parent)
         {
            throw new Error("给定的元件的parent不存在");
         }
         this.m_content = param1;
         this.m_sprite = new Sprite();
         param1.parent.addChildAt(this.m_sprite,param1.parent.getChildIndex(param1));
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:uint = 0;
         var _loc1_:BitmapData = new BitmapData(this.m_content.width,this.m_content.height,true,0);
         _loc1_.draw(this.m_content);
         this.m_sprite.graphics.clear();
         this.m_sprite.graphics.beginFill(0,0);
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_.width)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.height)
            {
               if(Boolean(_loc1_.getPixel32(_loc2_,_loc3_)))
               {
                  this.m_sprite.graphics.drawRect(_loc2_,_loc3_,1,1);
               }
               _loc3_++;
            }
            _loc2_++;
         }
         this.m_sprite.graphics.endFill();
         this.m_sprite.x = this.m_content.x;
         this.m_sprite.y = this.m_content.y;
         this.m_content.hitArea = this.m_sprite;
         this.m_sprite.mouseEnabled = false;
         this.m_sprite.mouseChildren = false;
         this.m_sprite.visible = false;
      }
   }
}

